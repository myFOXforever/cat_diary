import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';

abstract interface class WeightRepository {
  Stream<List<WeightRecord>> watchForDay(int catId, DateTime day);

  /// 截止到 [day] 当天结束前最近的一次称重。
  Stream<WeightRecord?> watchLatestUpTo(int catId, DateTime day);

  Stream<List<WeightRecord>> watchRange(int catId, DayRange range);

  Future<WeightRecord?> getById(int id);

  Future<int> create(int catId, WeightDraft draft);

  Future<void> update(int id, WeightDraft draft);

  Future<void> delete(int id);
}
