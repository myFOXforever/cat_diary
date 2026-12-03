import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/environment/domain/environment_record.dart';

abstract interface class EnvironmentRepository {
  Stream<List<EnvironmentRecord>> watchForDay(int catId, DateTime day);

  Stream<List<EnvironmentRecord>> watchRange(int catId, DayRange range);

  Future<EnvironmentRecord?> getById(int id);

  Future<int> create(int catId, EnvironmentDraft draft);

  Future<void> update(int id, EnvironmentDraft draft);

  Future<void> delete(int id);
}
