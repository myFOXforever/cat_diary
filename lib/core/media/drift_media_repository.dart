import 'dart:io';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/media_dao.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/media/media_repository.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:drift/drift.dart';

class DriftMediaRepository implements MediaRepository {
  const DriftMediaRepository(this._dao, this._storage);

  final MediaDao _dao;
  final MediaStorage _storage;

  @override
  Future<List<MediaAttachment>> getForOwner({
    required MediaOwnerType ownerType,
    required int ownerId,
  }) async {
    final rows = await _dao.getForOwner(ownerType.databaseValue, ownerId);
    return rows.map(_toDomain).toList(growable: false);
  }

  @override
  Future<MediaAttachment> add({
    required int catId,
    required MediaOwnerType ownerType,
    required int ownerId,
    required StoredMedia media,
    String? caption,
  }) async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final id = await _dao.insert(
      MediaAttachmentsCompanion.insert(
        catId: catId,
        ownerType: ownerType.databaseValue,
        ownerId: ownerId,
        originalPath: media.relativePath,
        createdAt: now,
        mimeType: Value<String?>(media.mimeType),
        fileSizeBytes: Value<int?>(media.fileSizeBytes),
        caption: Value<String?>(caption),
      ),
    );
    return MediaAttachment(
      id: id,
      catId: catId,
      ownerType: ownerType,
      ownerId: ownerId,
      relativePath: media.relativePath,
      mimeType: media.mimeType,
      fileSizeBytes: media.fileSizeBytes,
      caption: caption,
      createdAt: DateTime.fromMillisecondsSinceEpoch(now),
    );
  }

  @override
  Future<void> delete(int id) async {
    final row = await _dao.getById(id);
    if (row == null) {
      return;
    }
    await _dao.delete(id);
    await _storage.deleteRelative(row.originalPath);
  }

  @override
  Future<void> deleteForOwner({
    required MediaOwnerType ownerType,
    required int ownerId,
  }) async {
    final rows = await _dao.getForOwner(ownerType.databaseValue, ownerId);
    await _dao.deleteForOwner(ownerType.databaseValue, ownerId);
    for (final row in rows) {
      await _storage.deleteRelative(row.originalPath);
    }
  }

  @override
  Future<File> resolveFile(MediaAttachment attachment) {
    return _storage.resolveFile(attachment.relativePath);
  }

  MediaAttachment _toDomain(MediaAttachmentRow row) {
    return MediaAttachment(
      id: row.id,
      catId: row.catId,
      ownerType: MediaOwnerType.fromDatabase(row.ownerType),
      ownerId: row.ownerId,
      relativePath: row.originalPath,
      mimeType: row.mimeType,
      fileSizeBytes: row.fileSizeBytes,
      caption: row.caption,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }
}
