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

class _FakeScheduler implements ReminderScheduler {
  bool permissionGranted = true;
  int scheduledCount = 0;
  int cancelledCount = 0;
  final List<Reminder> scheduled = <Reminder>[];

  @override
  Future<void> initialize() async {}

  @override
  Future<bool> requestPermission() async => permissionGranted;

  @override
  Future<void> schedule(Reminder reminder) async {
    scheduledCount++;
    scheduled.add(reminder);
  }

  @override
  Future<void> cancel(Reminder reminder) async {
    cancelledCount++;
  }

  @override
  Future<void> rescheduleAll(List<Reminder> reminders) async {}
}

void main() {
  testWidgets('可以新增提醒并交给调度器', (tester) async {
    final database = await createTestDatabase();
    final scheduler = _FakeScheduler();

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

    expect(find.text('还没有提醒'), findsOneWidget);
    await tester.tap(find.byTooltip('新增提醒'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('新增提醒'), findsWidgets);
    final saveButton = find.byKey(const Key('reminder-save-button'));
    await tester.ensureVisible(saveButton);
    await tester.tap(saveButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('提醒已保存'), findsOneWidget);
    expect(scheduler.scheduledCount, 1);
    expect(scheduler.scheduled.single.title, '喂食提醒');

    final reminders = await database.select(database.reminders).get();
    expect(reminders, hasLength(1));
    expect(reminders.single.title, '喂食提醒');
    expect(reminders.single.enabled, isTrue);
    expect(find.text('喂食提醒'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}
