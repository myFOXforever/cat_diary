import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';

abstract interface class LitterRepository {
  Stream<List<LitterRecord>> watchForDay(int catId, DateTime day);

  Stream<List<LitterRecord>> watchRange(int catId, DayRange range);

  Future<LitterRecord?> getById(int id);

  Future<int> create(int catId, LitterDraft draft);

  Future<void> update(int id, LitterDraft draft);

  Future<void> delete(int id);
}
