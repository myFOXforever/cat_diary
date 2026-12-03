import 'package:cat_diary/core/database/daos/reminder_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/reminders/data/drift_reminder_repository.dart';
import 'package:cat_diary/features/reminders/data/local_reminder_scheduler.dart';
import 'package:cat_diary/features/reminders/domain/reminder.dart';
import 'package:cat_diary/features/reminders/domain/reminder_repository.dart';
import 'package:cat_diary/features/reminders/domain/reminder_scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final reminderRepositoryProvider = Provider<ReminderRepository>((ref) {
  return DriftReminderRepository(ReminderDao(ref.watch(appDatabaseProvider)));
});

final reminderSchedulerProvider = Provider<ReminderScheduler>((ref) {
  return LocalReminderScheduler();
});

final remindersProvider = StreamProvider<List<Reminder>>((ref) {
  final catId = ref.watch(primaryCatIdProvider);
  if (catId == null) {
    return Stream<List<Reminder>>.value(const <Reminder>[]);
  }
  return ref.watch(reminderRepositoryProvider).watchAll(catId);
});
