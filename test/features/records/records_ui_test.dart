import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/app/router.dart';
import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/core/database/daos/feeding_dao.dart';
import 'package:cat_diary/core/database/daos/litter_dao.dart';
import 'package:cat_diary/core/database/daos/mood_dao.dart';
import 'package:cat_diary/core/database/daos/water_dao.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/environment/data/weather_service.dart';
import 'package:cat_diary/features/environment/domain/weather_snapshot.dart';
import 'package:cat_diary/features/feeding/data/drift_feeding_repository.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/data/drift_litter_repository.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/mood/data/drift_mood_repository.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/quick_record_sheet.dart';
import 'package:cat_diary/features/water/data/drift_water_repository.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/data/drift_weight_repository.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_database.dart';

void main() {
  testWidgets('首页展示真实摘要与时间轴', (tester) async {
    final database = await createTestDatabase();
    final now = DateTime.now();
    final day = DateTime(now.year, now.month, now.day);
    final catId = (await database.select(database.cats).getSingle()).id;

    final feedingId = await DriftFeedingRepository(FeedingDao(database)).create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: true,
        offeredG: 40,
        leftoverG: 10,
        consumedG: 30,
        recordedAt: DateTime(day.year, day.month, day.day, 8),
      ),
    );
    await DriftWaterRepository(WaterDao(database)).create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: true,
        amountMl: 35,
        recordedAt: DateTime(day.year, day.month, day.day, 9),
      ),
    );
    await DriftLitterRepository(LitterDao(database)).create(
      catId,
      LitterDraft(
        litterType: LitterType.urine,
        recordedAt: DateTime(day.year, day.month, day.day, 10),
      ),
    );
    final weightId = await DriftWeightRepository(WeightDao(database)).create(
      catId,
      WeightDraft(
        weightKg: 3.9,
        recordedAt: DateTime(day.year, day.month, day.day, 11),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('40'), findsOneWidget);
    expect(find.text('35'), findsOneWidget);
    expect(find.text('1 / 0'), findsOneWidget);
    expect(find.text('3.9'), findsOneWidget);
    expect(
      find.byKey(ValueKey<String>('timeline-feeding-$feedingId')),
      findsOneWidget,
    );
    expect(
      find.byKey(ValueKey<String>('timeline-weight-$weightId')),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });

  testWidgets('通过悬浮按钮新增体重并联动首页', (tester) async {
    final database = await createTestDatabase();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byTooltip('添加记录'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(
      find.descendant(
        of: find.byType(QuickRecordSheet),
        matching: find.text('体重'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('新增体重'), findsOneWidget);
    expect(find.byType(AppBottomNav), findsNothing);

    final weightField = find.descendant(
      of: find.byKey(const Key('weight-kg-field')),
      matching: find.byType(TextField),
    );
    await tester.enterText(weightField, '4.1');
    await tester.pump();

    await tester.tap(find.byKey(const Key('record-save-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('体重记录已保存'), findsOneWidget);
    expect(find.text('4.1'), findsOneWidget);
    expect(find.byType(AppBottomNav), findsOneWidget);

    final weights = await database.select(database.weightRecords).get();
    expect(weights, hasLength(1));
    expect(weights.single.weightKg, 4.1);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });

  testWidgets('通过悬浮按钮新增用药并进入时间轴', (tester) async {
    final database = await createTestDatabase();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byTooltip('添加记录'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(
      find.descendant(
        of: find.byType(QuickRecordSheet),
        matching: find.text('用药'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('新增用药'), findsOneWidget);

    final nameField = find.descendant(
      of: find.byKey(const Key('medication-name-field')),
      matching: find.byType(TextField),
    );
    await tester.enterText(nameField, '滴耳液');
    await tester.pump();

    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pump();
    expect(find.text('添加照片'), findsOneWidget);

    await tester.tap(find.byKey(const Key('record-save-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('用药记录已保存'), findsOneWidget);
    expect(
      find.byKey(const ValueKey<String>('timeline-medication-1')),
      findsOneWidget,
    );

    final records = await database.select(database.medicationRecords).get();
    expect(records, hasLength(1));
    expect(records.single.medicationNameSnapshot, '滴耳液');

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });

  testWidgets('记录页按近7天筛选可跨日期查看记录', (tester) async {
    final database = await createTestDatabase();
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day, 8);
    final sixDaysAgo = DateTime(now.year, now.month, now.day - 6, 8);
    final tenDaysAgo = DateTime(now.year, now.month, now.day - 10, 8);
    final catId = (await database.select(database.cats).getSingle()).id;
    final repository = DriftFeedingRepository(FeedingDao(database));

    final todayId = await repository.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 10,
        recordedAt: today,
      ),
    );
    final recentId = await repository.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 20,
        recordedAt: sixDaysAgo,
      ),
    );
    final oldId = await repository.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 30,
        recordedAt: tenDaysAgo,
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final nav = find.byType(AppBottomNav);
    await tester.tap(find.descendant(of: nav, matching: find.text('记录')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(
      find.byKey(ValueKey<String>('timeline-feeding-$todayId')),
      findsOneWidget,
    );
    expect(
      find.byKey(ValueKey<String>('timeline-feeding-$recentId')),
      findsNothing,
    );

    await tester.tap(find.text('近7天'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 600));

    expect(
      find.byKey(ValueKey<String>('timeline-feeding-$todayId')),
      findsOneWidget,
    );
    expect(
      find.byKey(ValueKey<String>('timeline-feeding-$recentId')),
      findsOneWidget,
    );
    expect(
      find.byKey(ValueKey<String>('timeline-feeding-$oldId')),
      findsNothing,
    );
    expect(find.text('2 条'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });

  testWidgets('今日状态同步到首页并展示对应猫咪图案', (tester) async {
    final database = await createTestDatabase();
    appRouter.go(AppRoutes.home);
    final now = DateTime.now();
    final catId = (await database.select(database.cats).getSingle()).id;

    await DriftMoodRepository(MoodDao(database)).create(
      catId,
      MoodDraft(
        moodLevel: 5,
        appetiteLevel: AppetiteLevel.normal,
        activityLevel: ActivityLevel.active,
        note: '今天很粘人',
        recordedAt: DateTime(now.year, now.month, now.day, 9),
      ),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('今天精神很好'), findsOneWidget);
    expect(find.text('精神 很好 · 食欲正常 · 活跃 · 今天很粘人'), findsOneWidget);
    expect(find.text('😻'), findsOneWidget);
    expect(find.text('修改今日状态'), findsOneWidget);

    await tester.tap(find.byKey(const ValueKey<String>('today-hero')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('编辑状态'), findsOneWidget);

    appRouter.go(AppRoutes.home);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });

  testWidgets('环境记录可以通过定位导入天气', (tester) async {
    final database = await createTestDatabase();
    appRouter.go(AppRoutes.home);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          weatherServiceProvider.overrideWithValue(const _FakeWeatherService()),
        ],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byTooltip('添加记录'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(
      find.descendant(
        of: find.byType(QuickRecordSheet),
        matching: find.text('环境'),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('新增环境'), findsOneWidget);
    await tester.tap(find.byKey(const Key('environment-weather-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    final temperature = tester.widget<TextField>(
      find.descendant(
        of: find.byKey(const Key('environment-temperature-field')),
        matching: find.byType(TextField),
      ),
    );
    final humidity = tester.widget<TextField>(
      find.descendant(
        of: find.byKey(const Key('environment-humidity-field')),
        matching: find.byType(TextField),
      ),
    );
    expect(temperature.controller!.text, '12.5');
    expect(humidity.controller!.text, '48');

    await tester.tap(find.byKey(const Key('record-save-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    final rows = await database.select(database.environmentRecords).get();
    expect(rows, hasLength(1));
    expect(rows.single.temperatureC, 12.5);
    expect(rows.single.humidityPct, 48);
    expect(rows.single.source, 'WEATHER');

    await tester.pump(const Duration(seconds: 5));
    appRouter.go(AppRoutes.home);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}

class _FakeWeatherService implements WeatherService {
  const _FakeWeatherService();

  @override
  Future<WeatherSnapshot> currentWeather() async {
    return const WeatherSnapshot(temperatureC: 12.5, humidityPct: 48);
  }
}
