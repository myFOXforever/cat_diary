import 'package:cat_diary/features/reminders/domain/reminder.dart';

abstract interface class ReminderScheduler {
  Future<void> initialize();

  Future<bool> requestPermission();

  Future<void> schedule(Reminder reminder);

  Future<void> cancel(Reminder reminder);

  Future<void> rescheduleAll(List<Reminder> reminders);
}
