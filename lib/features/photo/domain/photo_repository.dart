import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/photo/domain/photo_record.dart';

abstract interface class PhotoRepository {
  Stream<List<PhotoRecord>> watchForDay(int catId, DateTime day);

  Stream<List<PhotoRecord>> watchRange(int catId, DayRange range);

  Future<PhotoRecord?> getById(int id);

  Future<int> create(int catId, PhotoRecordDraft draft);

  Future<void> update(int id, PhotoRecordDraft draft);

  Future<void> delete(int id);
}
