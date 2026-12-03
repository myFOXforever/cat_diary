import 'package:cat_diary/features/medical/domain/medical_record.dart';

abstract interface class MedicalRepository {
  Stream<List<MedicalRecord>> watchAll(int catId);

  Future<MedicalRecord?> getById(int id);

  Future<int> create(int catId, MedicalRecordDraft draft);

  Future<void> update(int id, MedicalRecordDraft draft);

  Future<void> delete(int id);
}
