import 'package:cat_diary/core/database/migrations/migration_registry.dart';
import 'package:cat_diary/core/database/tables/tables.dart';
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: <Type>[
    Cats,
    FoodCatalog,
    FeedingRecords,
    WaterRecords,
    LitterRecords,
    WeightRecords,
    Medications,
    MedicationRecords,
    MoodRecords,
    EnvironmentRecords,
    MediaAttachments,
    MedicalRecords,
    PhotoRecords,
    DailyNotes,
    Reminders,
  ],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(driftDatabase(name: 'cat_diary'));

  /// 测试时传入 `NativeDatabase.memory()`。
  AppDatabase.forTesting(super.executor);

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (migrator) async {
      await migrator.createAll();
    },
    onUpgrade: (migrator, from, to) async {
      await runMigrations(migrator, from: from, to: to);
    },
    beforeOpen: (details) async {
      // SQLite 的外键约束默认关闭，需在每个连接上开启。
      await customStatement('PRAGMA foreign_keys = ON');
    },
  );
}
