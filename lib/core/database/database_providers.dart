import 'package:cat_diary/core/database/app_database.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 应用默认数据库。
///
/// `main()` 会创建实例并覆盖此 provider，使默认猫咪在首帧前创建完成。
final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase();
  ref.onDispose(database.close);
  return database;
});
