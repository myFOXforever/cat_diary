import 'package:drift/drift.dart';

/// 按版本号逐级执行数据库迁移。
///
/// 新增 schema 版本时：
/// 1. 将 [AppDatabase.schemaVersion] 加一；
/// 2. 在下方 switch 中追加该版本的迁移步骤；
/// 3. 用真实旧库副本验证升级后的数据完整性。
Future<void> runMigrations(
  Migrator migrator, {
  required int from,
  required int to,
}) async {
  if (to <= from) {
    return;
  }

  for (var version = from + 1; version <= to; version++) {
    switch (version) {
      case 1:
        // v1 是初始基线；全新数据库通常走 onCreate，这里兼容早期内部版本。
        await migrator.createAll();
      default:
        throw StateError('缺少 v$version 的迁移步骤，请先在 migration_registry.dart 中补全。');
    }
  }
}
