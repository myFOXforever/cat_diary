import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';

abstract interface class WaterRepository {
  Stream<List<WaterRecord>> watchForDay(int catId, DateTime day);

  Stream<List<WaterRecord>> watchRange(int catId, DayRange range);

  Future<WaterRecord?> getById(int id);

  Future<int> create(int catId, WaterDraft draft);

  Future<void> update(int id, WaterDraft draft);

  Future<void> delete(int id);
}
