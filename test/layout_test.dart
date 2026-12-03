import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/test_database.dart';

void main() {
  testWidgets('窄屏下四个 Tab 与快捷记录弹层均无布局异常', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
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
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.takeException(), isNull);

    final nav = find.byType(AppBottomNav);
    for (final label in <String>['记录', '趋势', '我的', '首页']) {
      await tester.tap(find.descendant(of: nav, matching: find.text(label)));
      // 数据库流与弹层动画可能持续调度帧，这里只推进有限帧检查布局。
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
      expect(tester.takeException(), isNull, reason: '切换至 $label 时溢出');
    }

    await tester.tap(find.byTooltip('添加记录'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('想记录什么？'), findsOneWidget);
    expect(tester.takeException(), isNull);

    // 卸载 ProviderScope，并清掉 Drift 在取消流订阅时排的零延时任务。
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}
