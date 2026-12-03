import 'package:cat_diary/core/database/app_database.dart';
import 'package:drift/drift.dart';

class ReminderDao {
  const ReminderDao(this._db);

  final AppDatabase _db;

  Stream<List<ReminderRow>> watchAll(int catId) {
    return (_db.select(_db.reminders)
          ..where((table) => table.catId.equals(catId))
          ..orderBy(<OrderingTerm Function($RemindersTable)>[
            (table) => OrderingTerm.asc(table.hour),
            (table) => OrderingTerm.asc(table.minute),
            (table) => OrderingTerm.asc(table.id),
          ]))
        .watch();
  }

  Future<ReminderRow?> getById(int id) {
    return (_db.select(
      _db.reminders,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<List<ReminderRow>> getEnabled() {
    return (_db.select(_db.reminders)
          ..where((table) => table.enabled.equals(true))
          ..orderBy(<OrderingTerm Function($RemindersTable)>[
            (table) => OrderingTerm.asc(table.hour),
            (table) => OrderingTerm.asc(table.minute),
          ]))
        .get();
  }

  Future<int> insert(RemindersCompanion companion) {
    return _db.into(_db.reminders).insert(companion);
  }

  Future<int> update(int id, RemindersCompanion companion) {
    return (_db.update(
      _db.reminders,
    )..where((table) => table.id.equals(id))).write(companion);
  }

  Future<int> delete(int id) {
    return (_db.delete(
      _db.reminders,
    )..where((table) => table.id.equals(id))).go();
  }
}
