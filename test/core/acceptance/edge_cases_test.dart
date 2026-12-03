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
import 'package:cat_diary/features/records/domain/day_records.dart';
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

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    feeding = DriftFeedingRepository(FeedingDao(database));
    water = DriftWaterRepository(WaterDao(database));
    litter = DriftLitterRepository(LitterDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('跨本地午夜时记录归属到正确日期', () async {
    final day = DateTime(2026, 12, 3);
    final endOfDay = DateTime(2026, 12, 3, 23, 59, 59, 999);
    final nextDay = DateTime(2026, 12, 4);

    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 10,
        recordedAt: endOfDay,
      ),
    );
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 20,
        recordedAt: nextDay,
      ),
    );

    final dayRecords = await feeding.watchForDay(catId, day).first;
    expect(dayRecords, hasLength(1));
    expect(dayRecords.single.offeredG, 10);

    final range = await feeding
        .watchRange(
          catId,
          DayRange(startDay: day, endDay: DateTime(2026, 12, 4)),
        )
        .first;
    expect(range, hasLength(2));

    final summary = DaySummary.fromDayRecords(
      DayRecords(
        day: day,
        feeding: dayRecords,
        water: const <WaterRecord>[],
        litter: const <LitterRecord>[],
        weight: const <WeightRecord>[],
      ),
    );
    expect(summary.dryFoodOfferedG, 10);
  });

  test('未记录与已知 0 严格区分', () async {
    final day = DateTime(2026, 12, 3);
    final emptySummary = DaySummary.fromDayRecords(
      DayRecords(
        day: day,
        feeding: const <FeedingRecord>[],
        water: const <WaterRecord>[],
        litter: const <LitterRecord>[],
        weight: const <WeightRecord>[],
      ),
    );
    expect(emptySummary.dryFoodOfferedG, isNull);
    expect(emptySummary.directWaterMl, isNull);
    expect(emptySummary.urineCount, isNull);
    expect(emptySummary.stoolCount, isNull);

    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 0,
        recordedAt: DateTime(2026, 12, 3, 8),
      ),
    );
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        recordedAt: DateTime(2026, 12, 3, 9),
      ),
    );
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: true,
        amountMl: 0,
        recordedAt: DateTime(2026, 12, 3, 10),
      ),
    );
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: false,
        recordedAt: DateTime(2026, 12, 3, 11),
      ),
    );
    await litter.create(
      catId,
      LitterDraft(
        litterType: LitterType.stool,
        recordedAt: DateTime(2026, 12, 3, 12),
      ),
    );

    final records = DayRecords(
      day: day,
      feeding: await feeding.watchForDay(catId, day).first,
      water: await water.watchForDay(catId, day).first,
      litter: await litter.watchForDay(catId, day).first,
      weight: const <WeightRecord>[],
    );
    final summary = DaySummary.fromDayRecords(records);
    expect(summary.dryFoodOfferedG, 0);
    expect(summary.directWaterMl, 0);
    expect(summary.urineCount, 0);
    expect(summary.stoolCount, 1);
  });

  test('最新体重查询截止到所选日期且不会用未来记录', () async {
    final weight = DriftWeightRepository(WeightDao(database));
    final day = DateTime(2026, 12, 3);
    await weight.create(
      catId,
      WeightDraft(weightKg: 4.0, recordedAt: DateTime(2026, 12, 3, 8)),
    );
    await weight.create(
      catId,
      WeightDraft(weightKg: 4.3, recordedAt: DateTime(2026, 12, 4, 8)),
    );

    final latest = await weight.watchLatestUpTo(catId, day).first;
    expect(latest!.weightKg, 4.0);
    final future = await weight.watchForDay(catId, day).first;
    expect(future, hasLength(1));
  });
}
