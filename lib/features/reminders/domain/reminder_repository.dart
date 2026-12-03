import 'package:cat_diary/features/reminders/domain/reminder.dart';

abstract interface class ReminderRepository {
  Stream<List<Reminder>> watchAll(int catId);

  Future<Reminder?> getById(int id);

  Future<List<Reminder>> getEnabledReminders();

  Future<int> create(int catId, ReminderDraft draft);

  Future<void> update(int id, ReminderDraft draft);

  Future<void> setEnabled(int id, bool enabled);

  Future<void> delete(int id);
}
