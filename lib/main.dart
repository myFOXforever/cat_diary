import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/reminder_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/reminders/data/drift_reminder_repository.dart';
import 'package:cat_diary/features/reminders/data/local_reminder_scheduler.dart';
import 'package:cat_diary/features/reminders/presentation/providers/reminder_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final database = AppDatabase();
  // 首帧前确保存在一只可编辑的默认猫咪。
  await DriftCatRepository(CatDao(database)).ensureDefaultCat();

  final reminderScheduler = LocalReminderScheduler();
  try {
    await reminderScheduler.initialize();
    final reminderRepository = DriftReminderRepository(ReminderDao(database));
    await reminderScheduler.rescheduleAll(
      await reminderRepository.getEnabledReminders(),
    );
  } on Object {
    // 通知初始化失败不应阻塞应用；用户再次保存提醒时会重试。
  }

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(database),
        reminderSchedulerProvider.overrideWithValue(reminderScheduler),
      ],
      child: const CatDiaryApp(),
    ),
  );
}
