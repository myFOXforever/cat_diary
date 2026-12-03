# 数据库迁移

当前 schema：**v2**，基线脚本见 [`design/schema.sql`](../../../../design/schema.sql)。

v2 新增 `medical_records`（病历）与 `photo_records`（独立照片记录）两张表。

- 新版数据库由 `MigrationStrategy.onCreate` 创建全部表和索引。
- 旧版数据库升级统一走 `runMigrations`，按 `from + 1 … to` 逐级执行。
- `beforeOpen` 会为每个连接开启 `PRAGMA foreign_keys = ON`。

## 添加 v3

1. 在 `lib/core/database/tables/` 修改或新增表。
2. 把 `AppDatabase.schemaVersion` 从 2 改为 3。
3. 在 `migration_registry.dart` 的 `case 3` 中编写 `m.addColumn`、`m.createTable` 等步骤。
4. 复制一份 v2 数据库文件，测试升级后历史猫咪和记录仍然存在。
5. 运行 `dart run build_runner build --delete-conflicting-outputs` 和 `flutter test`。

不要直接修改 `onCreate` 来兼容旧表：`onCreate` 只负责全新安装，已有用户走迁移。
