import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/core/export/export_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final exportServiceProvider = Provider<ExportService>((ref) {
  return ExportService(ref.watch(appDatabaseProvider));
});
