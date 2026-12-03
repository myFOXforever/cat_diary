import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('MedicalRecordRow')
@TableIndex(name: 'idx_medical_cat_time', columns: {#catId, #visitAt})
class MedicalRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  IntColumn get visitAt => integer()();

  TextColumn get title => text()();

  TextColumn get clinic => text().nullable()();

  TextColumn get veterinarian => text().nullable()();

  TextColumn get diagnosis => text().nullable()();

  TextColumn get treatment => text().nullable()();

  TextColumn get medicationsText => text().nullable()();

  IntColumn get followUpAt => integer().nullable()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  IntColumn get updatedAt => integer()();
}
