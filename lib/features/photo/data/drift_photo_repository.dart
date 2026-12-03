import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/photo_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/photo/domain/photo_record.dart';
import 'package:cat_diary/features/photo/domain/photo_repository.dart';
import 'package:drift/drift.dart';

class DriftPhotoRepository implements PhotoRepository {
  const DriftPhotoRepository(this._dao);

  final PhotoDao _dao;

  @override
  Stream<List<PhotoRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<List<PhotoRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<PhotoRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, PhotoRecordDraft draft) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return _dao.insert(
      PhotoRecordsCompanion.insert(
        catId: catId,
        recordedAt: draft.recordedAt.millisecondsSinceEpoch,
        createdAt: now,
        updatedAt: now,
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, PhotoRecordDraft draft) async {
    final affected = await _dao.update(
      id,
      PhotoRecordsCompanion(
        recordedAt: Value<int>(draft.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
        updatedAt: Value<int>(DateTime.now().millisecondsSinceEpoch),
      ),
    );
    if (affected == 0) {
      throw StateError('照片记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('照片记录不存在');
    }
  }

  PhotoRecord _toDomain(PhotoRecordRow row) {
    return PhotoRecord(
      id: row.id,
      catId: row.catId,
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
