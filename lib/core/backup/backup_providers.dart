import 'package:cat_diary/core/backup/backup_service.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/core/media/media_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final backupServiceProvider = Provider<BackupService>((ref) {
  return BackupService(
    ref.watch(appDatabaseProvider),
    ref.watch(mediaStorageProvider),
  );
});
