import 'package:cat_diary/core/database/app_database.dart';
import 'package:drift/drift.dart';

class MedicationCatalogDao {
  const MedicationCatalogDao(this._db);

  final AppDatabase _db;

  Stream<List<MedicationRow>> watchAll(int catId) {
    return (_db.select(_db.medications)
          ..where((table) => table.catId.equals(catId))
          ..orderBy(<OrderingTerm Function($MedicationsTable)>[
            (table) => OrderingTerm.asc(table.name),
            (table) => OrderingTerm.asc(table.id),
          ]))
        .watch();
  }

  Future<MedicationRow?> getById(int id) {
    return (_db.select(
      _db.medications,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<int> insert(MedicationsCompanion companion) {
    return _db.into(_db.medications).insert(companion);
  }

  Future<int> update(int id, MedicationsCompanion companion) {
    return (_db.update(
      _db.medications,
    )..where((table) => table.id.equals(id))).write(companion);
  }

  Future<int> delete(int id) {
    return (_db.delete(
      _db.medications,
    )..where((table) => table.id.equals(id))).go();
  }
}
