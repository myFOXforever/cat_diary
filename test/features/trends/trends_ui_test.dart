import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/core/database/daos/feeding_dao.dart';
import 'package:cat_diary/core/database/daos/litter_dao.dart';
import 'package:cat_diary/core/database/daos/water_dao.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/feeding/data/drift_feeding_repository.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/data/drift_litter_repository.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/water/data/drift_water_repository.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/data/drift_weight_repository.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_database.dart';

void main() {
  testWidgets('趋势页展示体重曲线和饮食/饮水/排泄统计', (tester) async {
    final database = await createTestDatabase();
    final now = DateTime.now();
    final catId = (await database.select(database.cats).getSingle()).id;

    final weightRepository = DriftWeightRepository(WeightDao(database));
    await weightRepository.create(
      catId,
      WeightDraft(
        weightKg: 4,
        recordedAt: DateTime(now.year, now.month, now.day - 1, 9),
      ),
    );
    await weightRepository.create(
      catId,
      WeightDraft(
        weightKg: 4.2,
        recordedAt: DateTime(now.year, now.month, now.day, 9),
      ),
    );
    await DriftFeedingRepository(FeedingDao(database)).create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        consumedKnown: false,
        offeredG: 50,
        recordedAt: DateTime(now.year, now.month, now.day, 8),
      ),
    );
    await DriftWaterRepository(WaterDao(database)).create(
      catId,
      WaterDraft(
        source: WaterSource.direct,
        measured: true,
        amountMl: 30,
        recordedAt: DateTime(now.year, now.month, now.day, 10),
      ),
    );
    await DriftLitterRepository(LitterDao(database)).create(
      catId,
      LitterDraft(
        litterType: LitterType.urine,
        recordedAt: DateTime(now.year, now.month, now.day, 11),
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
    await tester.tap(find.descendant(of: nav, matching: find.text('趋势')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.byType(LineChart), findsOneWidget);
    expect(find.byType(BarChart), findsNWidgets(2));
    expect(find.text('最近 4.2 kg'), findsOneWidget);
    expect(find.text('日均 50 g'), findsOneWidget);
    expect(find.text('日均 30 ml'), findsOneWidget);
    expect(find.text('排尿 1 · 排便 0'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}
