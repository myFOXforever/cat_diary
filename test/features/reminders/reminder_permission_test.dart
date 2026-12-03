import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/reminders/domain/reminder.dart';
import 'package:cat_diary/features/reminders/domain/reminder_scheduler.dart';
import 'package:cat_diary/features/reminders/presentation/providers/reminder_providers.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_database.dart';

class _DeniedScheduler implements ReminderScheduler {
  int scheduledCount = 0;

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async => false;

  @override
  Future<void> schedule(Reminder reminder) async {
    scheduledCount++;
  }

  @override
  Future<void> cancel(Reminder reminder) async {}

  @override
  Future<void> rescheduleAll(List<Reminder> reminders) async {}
}

void main() {
  testWidgets('通知权限被拒绝时提醒保存为关闭状态', (tester) async {
    final database = await createTestDatabase();
    final scheduler = _DeniedScheduler();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          reminderSchedulerProvider.overrideWithValue(scheduler),
        ],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final nav = find.byType(AppBottomNav);
    await tester.tap(find.descendant(of: nav, matching: find.text('我的')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final remindersEntry = find.text('提醒设置');
    await tester.ensureVisible(remindersEntry);
    await tester.tap(remindersEntry);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byTooltip('新增提醒'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final saveButton = find.byKey(const Key('reminder-save-button'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('提醒已保存但通知权限未开启，已保持关闭'), findsOneWidget);
    expect(scheduler.scheduledCount, 0);

    final reminders = await database.select(database.reminders).get();
    expect(reminders, hasLength(1));
    expect(reminders.single.enabled, isFalse);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}
