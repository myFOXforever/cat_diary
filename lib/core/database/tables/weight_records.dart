import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('WeightRecordRow')
@TableIndex(name: 'idx_weight_cat_time', columns: {#catId, #recordedAt})
class WeightRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  RealColumn get weightKg => real()();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  List<String> get customConstraints => const <String>['CHECK (weight_kg > 0)'];
}
