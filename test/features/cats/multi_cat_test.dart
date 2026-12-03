import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_database.dart';

void main() {
  testWidgets('可以创建第二只猫并切换当前猫咪', (tester) async {
    final database = await createTestDatabase();
    final repository = DriftCatRepository(CatDao(database));
    await repository.createCat('咪咪');

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final nav = find.byType(AppBottomNav);
    await tester.tap(find.descendant(of: nav, matching: find.text('我的')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final manageEntry = find.text('猫咪管理');
    await tester.ensureVisible(manageEntry);
    await tester.tap(manageEntry);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('小橘'), findsWidgets);
    expect(find.text('咪咪'), findsOneWidget);

    await tester.tap(find.text('咪咪'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('咪咪'), findsWidgets);
    expect(find.text('编辑 咪咪 的档案'), findsOneWidget);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}
