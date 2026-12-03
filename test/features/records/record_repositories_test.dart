import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/feeding_dao.dart';
import 'package:cat_diary/core/database/daos/litter_dao.dart';
import 'package:cat_diary/core/database/daos/water_dao.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/feeding/data/drift_feeding_repository.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/data/drift_litter_repository.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/records/domain/day_records.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/water/data/drift_water_repository.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/data/drift_weight_repository.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late int catId;
  late DriftFeedingRepository feeding;
  late DriftWaterRepository water;
  late DriftLitterRepository litter;
  late DriftWeightRepository weight;

  final day = DateTime(2026, 12, 3);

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

  test('饮食：未知摄入保持 null，已知后可更新并删除', () async {
    final firstId = await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        recordedAt: DateTime(2026, 12, 3, 8),
        offeredG: 40,
        foodName: '主粮',
      ),
    );
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        recordedAt: DateTime(2026, 12, 4, 1),
        offeredG: 30,
      ),
    );

    final records = await feeding.watchForDay(catId, day).first;
    expect(records, hasLength(1));
    expect(records.single.id, firstId);
    expect(records.single.consumedKnown, isFalse);
    expect(records.single.consumedG, isNull);

    await feeding.update(
      firstId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: true,
        recordedAt: DateTime(2026, 12, 3, 8),
        offeredG: 40,
        leftoverG: 10,
        consumedG: 30,
      ),
    );
    final updated = await feeding.getById(firstId);
    expect(updated!.consumedG, 30);
    expect(updated.consumedKnown, isTrue);

    await feeding.delete(firstId);
    expect(await feeding.getById(firstId), isNull);
  });

  test('饮水：未测量的主动饮水不进入统计，测量为 0 要保留 0', () async {
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: true,
        amountMl: 0,
        recordedAt: DateTime(2026, 12, 3, 9),
      ),
    );
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: false,
        recordedAt: DateTime(2026, 12, 3, 10),
      ),
    );
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.wetFood,
        measured: true,
        amountMl: 100,
        recordedAt: DateTime(2026, 12, 3, 11),
      ),
    );

    final records = await water.watchForDay(catId, day).first;
    final summary = DaySummary.fromDayRecords(
      DayRecords(
        day: day,
        feeding: const <FeedingRecord>[],
        water: records,
        litter: const <LitterRecord>[],
        weight: const <WeightRecord>[],
      ),
    );
    expect(summary.directWaterMl, 0);
    expect(summary.dryFoodOfferedG, isNull);
    expect(summary.urineCount, isNull);
  });

  test('饮食摘要只统计已知投放的干粮', () async {
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        recordedAt: DateTime(2026, 12, 3, 8),
        offeredG: 40,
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
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.treat,
        consumedKnown: false,
        recordedAt: DateTime(2026, 12, 3, 10),
        offeredG: 15,
      ),
    );

    final records = await feeding.watchForDay(catId, day).first;
    final summary = DaySummary.fromDayRecords(
      DayRecords(
        day: day,
        feeding: records,
        water: const <WaterRecord>[],
        litter: const <LitterRecord>[],
        weight: const <WeightRecord>[],
      ),
    );
    expect(summary.dryFoodOfferedG, 40);
  });

  test('排泄：异常标记往返 JSON，尿液不保存形态', () async {
    final stoolId = await litter.create(
      catId,
      LitterDraft(
        litterType: LitterType.stool,
        amountLevel: LitterAmountLevel.normal,
        consistency: LitterConsistency.soft,
        color: '棕色',
        abnormalities: const <LitterAbnormality>[
          LitterAbnormality.mucus,
          LitterAbnormality.blood,
        ],
        recordedAt: DateTime(2026, 12, 3, 12),
      ),
    );
    final urineId = await litter.create(
      catId,
      LitterDraft(
        litterType: LitterType.urine,
        consistency: LitterConsistency.formed,
        recordedAt: DateTime(2026, 12, 3, 13),
      ),
    );

    final stool = await litter.getById(stoolId);
    expect(
      stool!.abnormalities,
      containsAll(<LitterAbnormality>[
        LitterAbnormality.blood,
        LitterAbnormality.mucus,
      ]),
    );
    expect(stool.consistency, LitterConsistency.soft);

    final urine = await litter.getById(urineId);
    expect(urine!.consistency, isNull);
    expect(urine.abnormalities, isEmpty);
  });

  test('体重：最近一次称重按日期截止查询，且拒绝非正数', () async {
    await weight.create(
      catId,
      WeightDraft(weightKg: 4, recordedAt: DateTime(2026, 12, 2, 9)),
    );
    final currentId = await weight.create(
      catId,
      WeightDraft(weightKg: 4.2, recordedAt: DateTime(2026, 12, 3, 9)),
    );
    await weight.create(
      catId,
      WeightDraft(weightKg: 5, recordedAt: DateTime(2026, 12, 4, 9)),
    );

    final latest = await weight.watchLatestUpTo(catId, day).first;
    expect(latest!.id, currentId);
    expect(latest.weightKg, 4.2);
    final dayRecords = await weight.watchForDay(catId, day).first;
    expect(dayRecords, hasLength(1));

    expect(
      () => weight.create(
        catId,
        WeightDraft(weightKg: 0, recordedAt: DateTime(2026, 12, 3, 10)),
      ),
      throwsArgumentError,
    );
  });

  test('时间轴按时间倒序合并四类记录', () async {
    await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        recordedAt: DateTime(2026, 12, 3, 8),
      ),
    );
    await water.create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: true,
        amountMl: 20,
        recordedAt: DateTime(2026, 12, 3, 9),
      ),
    );
    await litter.create(
      catId,
      LitterDraft(
        litterType: LitterType.urine,
        recordedAt: DateTime(2026, 12, 3, 10),
      ),
    );
    final weightId = await weight.create(
      catId,
      WeightDraft(weightKg: 3.9, recordedAt: DateTime(2026, 12, 3, 11)),
    );

    final latest = await weight.watchLatestUpTo(catId, day).first;
    final records = DayRecords(
      day: day,
      feeding: await feeding.watchForDay(catId, day).first,
      water: await water.watchForDay(catId, day).first,
      litter: await litter.watchForDay(catId, day).first,
      weight: await weight.watchForDay(catId, day).first,
      latestWeight: latest,
    );
    final timeline = buildTimelineEntries(records);
    expect(timeline, hasLength(4));
    expect(timeline.first.type, RecordType.weight);
    expect(timeline.first.recordId, weightId);
    expect(timeline.first.recordedAt, DateTime(2026, 12, 3, 11));
    expect(records.weight.single.id, weightId);
    expect(records.latestWeight?.weightKg, 3.9);
  });
}
