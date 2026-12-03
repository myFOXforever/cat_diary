import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('MediaAttachmentRow')
@TableIndex(name: 'idx_media_owner', columns: {#ownerType, #ownerId})
class MediaAttachments extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  /// FEEDING / WATER / LITTER / WEIGHT / MEDICATION / MOOD / ENVIRONMENT /
  /// MEDICAL / PHOTO / DAILY
  TextColumn get ownerType => text()();

  IntColumn get ownerId => integer()();

  /// 相对于应用私有媒体目录的相对路径。
  TextColumn get originalPath => text()();

  TextColumn get thumbnailPath => text().nullable()();

  TextColumn get mimeType => text().nullable()();

  IntColumn get fileSizeBytes => integer().nullable()();

  TextColumn get caption => text().nullable()();

  IntColumn get createdAt => integer()();
}
