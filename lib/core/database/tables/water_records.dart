import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('WaterRecordRow')
@TableIndex(name: 'idx_water_cat_time', columns: {#catId, #recordedAt})
class WaterRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  RealColumn get amountMl => real().nullable()();

  /// DIRECT / WET_FOOD / OTHER
  TextColumn get source => text().withDefault(const Constant('DIRECT'))();

  /// false 表示用户没有实际测量，amount 可能为 null。
  BoolColumn get measured => boolean().withDefault(const Constant(true))();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    'CHECK (amount_ml IS NULL OR amount_ml >= 0)',
  ];
}
