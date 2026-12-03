import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:cat_diary/core/database/tables/food_catalog.dart';
import 'package:drift/drift.dart';

@DataClassName('FeedingRecordRow')
@TableIndex(name: 'idx_feeding_cat_time', columns: {#catId, #recordedAt})
class FeedingRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  IntColumn get foodId => integer().nullable().references(
    FoodCatalog,
    #id,
    onDelete: KeyAction.setNull,
  )();

  TextColumn get foodType => text()();

  TextColumn get brandSnapshot => text().nullable()();

  TextColumn get foodNameSnapshot => text().nullable()();

  RealColumn get offeredG => real().nullable()();

  RealColumn get leftoverG => real().nullable()();

  RealColumn get consumedG => real().nullable()();

  /// false 表示摄入量未知，此时 [consumedG] 必须保持 null。
  BoolColumn get consumedKnown =>
      boolean().withDefault(const Constant(false))();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  IntColumn get updatedAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    'CHECK (offered_g IS NULL OR offered_g >= 0)',
    'CHECK (leftover_g IS NULL OR leftover_g >= 0)',
    'CHECK (consumed_g IS NULL OR consumed_g >= 0)',
  ];
}
