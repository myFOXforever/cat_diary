import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('LitterRecordRow')
@TableIndex(name: 'idx_litter_cat_time', columns: {#catId, #recordedAt})
class LitterRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  /// URINE / STOOL
  TextColumn get litterType => text()();

  /// SMALL / NORMAL / LARGE / UNKNOWN
  TextColumn get amountLevel => text().nullable()();

  TextColumn get color => text().nullable()();

  /// FORMED / HARD / SOFT / PASTE / WATERY / UNKNOWN
  TextColumn get consistency => text().nullable()();

  TextColumn get abnormalFlagsJson => text().nullable()();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    '''CHECK (litter_type IN ('URINE', 'STOOL'))''',
  ];
}
