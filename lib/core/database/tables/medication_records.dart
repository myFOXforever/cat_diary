import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:cat_diary/core/database/tables/medications.dart';
import 'package:drift/drift.dart';

@DataClassName('MedicationRecordRow')
@TableIndex(name: 'idx_medicine_cat_time', columns: {#catId, #recordedAt})
class MedicationRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  IntColumn get medicationId => integer().nullable().references(
    Medications,
    #id,
    onDelete: KeyAction.setNull,
  )();

  TextColumn get medicationNameSnapshot => text()();

  RealColumn get doseValue => real().nullable()();

  TextColumn get doseUnit => text().nullable()();

  TextColumn get route => text().nullable()();

  /// DONE / SKIPPED / PENDING
  TextColumn get status => text().withDefault(const Constant('DONE'))();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    '''CHECK (status IN ('DONE', 'SKIPPED', 'PENDING'))''',
  ];
}
