import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/feeding_dao.dart';
import 'package:cat_diary/core/database/daos/litter_dao.dart';
import 'package:cat_diary/core/database/daos/water_dao.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/feeding/data/drift_feeding_repository.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/data/drift_litter_repository.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/records/domain/range_records.dart';
import 'package:cat_diary/features/trends/domain/trend_statistics.dart';
import 'package:cat_diary/features/water/data/drift_water_repository.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/data/drift_weight_repository.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late int catId;
  late DriftFeedingRepository feeding;
  late DriftWaterRepository water;
  late DriftLitterRepository litter;
  late DriftWeightRepository weight;

  final range = DayRange(
    startDay: DateTime(2026, 12, 1),
    endDay: DateTime(2026, 12, 3),
  );

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    feeding = DriftFeedingRepository(FeedingDao(database));
    water = DriftWaterRepository(WaterDao(database));
    litter = DriftLitterRepository(LitterDao(database));
    weight = DriftWeightRepository(WeightDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('区间查询包含首尾日期并排除区间外记录', () async {
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 10,
        recordedAt: DateTime(2026, 12, 1),
      ),
    );
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 20,
        recordedAt: DateTime(2026, 12, 3, 23, 59, 59),
      ),
    );
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 30,
        recordedAt: DateTime(2026, 12, 4),
      ),
    );

    final records = await feeding.watchRange(catId, range).first;
    expect(records, hasLength(2));
  });

  test('趋势只基于真实记录聚合，缺失日期不补 0', () async {
    await weight.create(
      catId,
      WeightDraft(weightKg: 4, recordedAt: DateTime(2026, 12, 1, 8)),
    );
    await weight.create(
      catId,
      WeightDraft(weightKg: 4.2, recordedAt: DateTime(2026, 12, 2, 8)),
    );
    await weight.create(
      catId,
      WeightDraft(weightKg: 9, recordedAt: DateTime(2026, 12, 4, 8)),
    );

    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 40,
        recordedAt: DateTime(2026, 12, 1, 9),
      ),
    );
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: true,
        offeredG: 20,
        consumedG: 15,
        recordedAt: DateTime(2026, 12, 1, 18),
      ),
    );
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.treat,
        consumedKnown: false,
        offeredG: 10,
        recordedAt: DateTime(2026, 12, 2, 9),
      ),
    );

    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: true,
        amountMl: 35,
        recordedAt: DateTime(2026, 12, 1, 10),
      ),
    );
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: true,
        amountMl: 0,
        recordedAt: DateTime(2026, 12, 2, 10),
      ),
    );
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.wetFood,
        measured: true,
        amountMl: 100,
        recordedAt: DateTime(2026, 12, 3, 10),
      ),
    );

    await litter.create(
      catId,
      LitterDraft(
        litterType: LitterType.urine,
        recordedAt: DateTime(2026, 12, 1, 11),
      ),
    );
    await litter.create(
      catId,
      LitterDraft(
        litterType: LitterType.stool,
        abnormalities: const <LitterAbnormality>[LitterAbnormality.mucus],
        recordedAt: DateTime(2026, 12, 1, 12),
      ),
    );
    await litter.create(
      catId,
      LitterDraft(
        litterType: LitterType.urine,
        recordedAt: DateTime(2026, 12, 2, 11),
      ),
    );

    final data = RangeRecords(
      range: range,
      feeding: await feeding.watchRange(catId, range).first,
      water: await water.watchRange(catId, range).first,
      litter: await litter.watchRange(catId, range).first,
      weight: await weight.watchRange(catId, range).first,
      medication: const [],
      mood: const [],
      environment: const [],
      photos: const [],
    );
    final stats = TrendStatistics.fromRangeRecords(data);

    expect(stats.weight.points, hasLength(2));
    expect(stats.weight.latestWeightKg, 4.2);
    expect(stats.weight.changeKg, closeTo(0.2, 0.0001));

    expect(stats.feeding.dailyOfferedG, hasLength(1));
    expect(stats.feeding.dailyOfferedG.single.value, 60);
    expect(stats.feeding.averageOfferedG, 60);
    expect(stats.feeding.totalKnownConsumedG, 15);
    expect(stats.feeding.unknownIntakeCount, 2);

    expect(stats.water.dailyMl, hasLength(2));
    expect(stats.water.dailyMl[1].value, 0);
    expect(stats.water.totalMl, 35);
    expect(stats.water.averageMl, 17.5);

    expect(stats.litter.days, hasLength(2));
    expect(stats.litter.totalUrine, 2);
    expect(stats.litter.totalStool, 1);
    expect(stats.litter.abnormalRecords, 1);
    expect(stats.isEmpty, isFalse);
  });

  test('空区间统计全部为空', () {
    final stats = TrendStatistics.fromRangeRecords(
      RangeRecords(
        range: range,
        feeding: const <FeedingRecord>[],
        water: const <WaterRecord>[],
        litter: const <LitterRecord>[],
        weight: const <WeightRecord>[],
        medication: const [],
        mood: const [],
        environment: const [],
        photos: const [],
      ),
    );

    expect(stats.weight.isEmpty, isTrue);
    expect(stats.feeding.hasOfferedData, isFalse);
    expect(stats.water.isEmpty, isTrue);
    expect(stats.litter.isEmpty, isTrue);
    expect(stats.isEmpty, isTrue);
  });
}
