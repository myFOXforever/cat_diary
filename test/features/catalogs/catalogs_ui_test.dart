import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_database.dart';

Future<void> _openProfileAndCatalog(
  WidgetTester tester,
  String catalogName,
) async {
  if (find.byType(AppBottomNav).evaluate().isEmpty) {
    await tester.tap(find.byType(BackButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
  }
  final nav = find.byType(AppBottomNav);
  await tester.tap(find.descendant(of: nav, matching: find.text('我的')));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
  final entry = find.text(catalogName);
  await tester.ensureVisible(entry);
  await tester.tap(entry);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 500));
}

Future<void> _cleanup(WidgetTester tester, AppDatabase database) async {
  await tester.pump(const Duration(seconds: 5));
  await tester.pumpWidget(const SizedBox.shrink());
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 1));
  await database.close();
}

void main() {
  testWidgets('可以通过食物档案页面新增食物', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = await createTestDatabase();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await _openProfileAndCatalog(tester, '食物档案');
    expect(find.text('还没有食物档案'), findsOneWidget);

    await tester.tap(find.byTooltip('新增食物'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final nameField = find.descendant(
      of: find.byKey(const Key('food-catalog-name-field')),
      matching: find.byType(TextField),
    );
    await tester.enterText(nameField, '测试主粮');
    await tester.pump();

    await tester.tap(
      find.byKey(const ValueKey<String>('food-package-unit-kg')),
    );
    await tester.pump();
    await tester.enterText(
      find.descendant(
        of: find.byKey(const Key('food-catalog-package-field')),
        matching: find.byType(TextField),
      ),
      '1.5',
    );
    await tester.pump();

    final saveButton = find.byKey(const Key('food-catalog-save-button'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('食物档案已保存'), findsOneWidget);
    expect(find.textContaining('1.5 kg'), findsOneWidget);
    final rows = await database.select(database.foodCatalog).get();
    expect(rows, hasLength(1));
    expect(rows.single.name, '测试主粮');
    expect(rows.single.packageSizeG, 1500);

    await tester.tap(find.byType(BackButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await _cleanup(tester, database);
  });

  testWidgets('可以通过药品档案页面新增药品', (tester) async {
    final database = await createTestDatabase();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await _openProfileAndCatalog(tester, '药品档案');
    expect(find.text('还没有药品档案'), findsOneWidget);

    await tester.tap(find.byTooltip('新增药品'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final nameField = find.descendant(
      of: find.byKey(const Key('medication-catalog-name-field')),
      matching: find.byType(TextField),
    );
    await tester.enterText(nameField, '驱虫药');
    await tester.pump();

    final saveButton = find.byKey(const Key('medication-catalog-save-button'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('药品档案已保存'), findsOneWidget);
    final rows = await database.select(database.medications).get();
    expect(rows, hasLength(1));
    expect(rows.single.name, '驱虫药');

    await tester.tap(find.byType(BackButton));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await _cleanup(tester, database);
  });
}
