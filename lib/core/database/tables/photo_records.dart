import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('PhotoRecordRow')
@TableIndex(name: 'idx_photo_cat_time', columns: {#catId, #recordedAt})
class PhotoRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  IntColumn get updatedAt => integer()();
}
