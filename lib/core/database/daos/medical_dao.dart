import 'package:cat_diary/core/database/app_database.dart';
import 'package:drift/drift.dart';

class MedicalDao {
  const MedicalDao(this._db);

  final AppDatabase _db;

  Stream<List<MedicalRecordRow>> watchAll(int catId) {
    return (_db.select(_db.medicalRecords)
          ..where((table) => table.catId.equals(catId))
          ..orderBy(<OrderingTerm Function($MedicalRecordsTable)>[
            (table) => OrderingTerm.desc(table.visitAt),
            (table) => OrderingTerm.desc(table.id),
          ]))
        .watch();
  }

  Future<MedicalRecordRow?> getById(int id) {
    return (_db.select(
      _db.medicalRecords,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<int> insert(MedicalRecordsCompanion companion) {
    return _db.into(_db.medicalRecords).insert(companion);
  }

  Future<int> update(int id, MedicalRecordsCompanion companion) {
    return (_db.update(
      _db.medicalRecords,
    )..where((table) => table.id.equals(id))).write(companion);
  }

  Future<int> delete(int id) {
    return (_db.delete(
      _db.medicalRecords,
    )..where((table) => table.id.equals(id))).go();
  }
}
