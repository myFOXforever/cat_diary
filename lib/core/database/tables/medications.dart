import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('MedicationRow')
class Medications extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  TextColumn get name => text()();

  TextColumn get strength => text().nullable()();

  TextColumn get defaultDose => text().nullable()();

  TextColumn get route => text().nullable()();

  TextColumn get instructions => text().nullable()();

  TextColumn get prescribingVet => text().nullable()();

  IntColumn get createdAt => integer()();
}
