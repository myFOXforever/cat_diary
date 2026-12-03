import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';

abstract interface class FeedingRepository {
  Stream<List<FeedingRecord>> watchForDay(int catId, DateTime day);

  Stream<List<FeedingRecord>> watchRange(int catId, DayRange range);

  Future<FeedingRecord?> getById(int id);

  Future<int> create(int catId, FeedingDraft draft);

  Future<void> update(int id, FeedingDraft draft);

  Future<void> delete(int id);
}
