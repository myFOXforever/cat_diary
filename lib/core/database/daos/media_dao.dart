import 'package:cat_diary/core/database/app_database.dart';
import 'package:drift/drift.dart';

class MediaDao {
  const MediaDao(this._db);

  final AppDatabase _db;

  Future<List<MediaAttachmentRow>> getForOwner(String ownerType, int ownerId) {
    return (_db.select(_db.mediaAttachments)
          ..where(
            (table) =>
                table.ownerType.equals(ownerType) &
                table.ownerId.equals(ownerId),
          )
          ..orderBy(<OrderingTerm Function($MediaAttachmentsTable)>[
            (table) => OrderingTerm.asc(table.createdAt),
            (table) => OrderingTerm.asc(table.id),
          ]))
        .get();
  }

  Future<MediaAttachmentRow?> getById(int id) {
    return (_db.select(
      _db.mediaAttachments,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<int> insert(MediaAttachmentsCompanion companion) {
    return _db.into(_db.mediaAttachments).insert(companion);
  }

  Future<int> delete(int id) {
    return (_db.delete(
      _db.mediaAttachments,
    )..where((table) => table.id.equals(id))).go();
  }

  Future<int> deleteForOwner(String ownerType, int ownerId) {
    return (_db.delete(_db.mediaAttachments)..where(
          (table) =>
              table.ownerType.equals(ownerType) & table.ownerId.equals(ownerId),
        ))
        .go();
  }
}
