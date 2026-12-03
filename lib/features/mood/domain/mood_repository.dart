import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';

abstract interface class MoodRepository {
  Stream<List<MoodRecord>> watchForDay(int catId, DateTime day);

  Stream<List<MoodRecord>> watchRange(int catId, DayRange range);

  Future<MoodRecord?> getById(int id);

  Future<int> create(int catId, MoodDraft draft);

  Future<void> update(int id, MoodDraft draft);

  Future<void> delete(int id);
}
