import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';

abstract interface class MedicationRepository {
  Stream<List<MedicationRecord>> watchForDay(int catId, DateTime day);

  Stream<List<MedicationRecord>> watchRange(int catId, DayRange range);

  Future<MedicationRecord?> getById(int id);

  Future<int> create(int catId, MedicationDraft draft);

  Future<void> update(int id, MedicationDraft draft);

  Future<void> delete(int id);
}
