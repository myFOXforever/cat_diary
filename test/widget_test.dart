import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/test_database.dart';

void main() {
  testWidgets('首页骨架和底部导航可以正常渲染', (tester) async {
    final database = await createTestDatabase();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('🐾 爱宠日记'), findsOneWidget);
    expect(find.text('记录它的每一天'), findsOneWidget);
    expect(find.text('今天也要元气满满！'), findsNothing);
    expect(find.text('今日小档案'), findsOneWidget);
    expect(find.text('快速记录'), findsNothing);
    expect(
      find.byKey(const ValueKey<String>('record-card-feeding')),
      findsOneWidget,
    );

    final nav = find.byType(AppBottomNav);
    expect(nav, findsOneWidget);
    for (final label in <String>['首页', '记录', '趋势', '我的']) {
      expect(
        find.descendant(of: nav, matching: find.text(label)),
        findsOneWidget,
      );
    }

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}
