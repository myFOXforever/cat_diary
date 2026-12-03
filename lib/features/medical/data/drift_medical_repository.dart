import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/medical_dao.dart';
import 'package:cat_diary/features/medical/domain/medical_record.dart';
import 'package:cat_diary/features/medical/domain/medical_repository.dart';
import 'package:drift/drift.dart';

class DriftMedicalRepository implements MedicalRepository {
  const DriftMedicalRepository(this._dao);

  final MedicalDao _dao;

  @override
  Stream<List<MedicalRecord>> watchAll(int catId) {
    return _dao
        .watchAll(catId)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<MedicalRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, MedicalRecordDraft draft) {
    _validate(draft);
    final now = DateTime.now().millisecondsSinceEpoch;
    return _dao.insert(
      MedicalRecordsCompanion.insert(
        catId: catId,
        visitAt: draft.visitAt.millisecondsSinceEpoch,
        title: draft.title.trim(),
        createdAt: now,
        updatedAt: now,
        clinic: Value<String?>(_nullIfBlank(draft.clinic)),
        veterinarian: Value<String?>(_nullIfBlank(draft.veterinarian)),
        diagnosis: Value<String?>(_nullIfBlank(draft.diagnosis)),
        treatment: Value<String?>(_nullIfBlank(draft.treatment)),
        medicationsText: Value<String?>(_nullIfBlank(draft.medicationsText)),
        followUpAt: Value<int?>(draft.followUpAt?.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, MedicalRecordDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      MedicalRecordsCompanion(
        visitAt: Value<int>(draft.visitAt.millisecondsSinceEpoch),
        title: Value<String>(draft.title.trim()),
        clinic: Value<String?>(_nullIfBlank(draft.clinic)),
        veterinarian: Value<String?>(_nullIfBlank(draft.veterinarian)),
        diagnosis: Value<String?>(_nullIfBlank(draft.diagnosis)),
        treatment: Value<String?>(_nullIfBlank(draft.treatment)),
        medicationsText: Value<String?>(_nullIfBlank(draft.medicationsText)),
        followUpAt: Value<int?>(draft.followUpAt?.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
        updatedAt: Value<int>(DateTime.now().millisecondsSinceEpoch),
      ),
    );
    if (affected == 0) {
      throw StateError('病历不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('病历不存在');
    }
  }

  void _validate(MedicalRecordDraft draft) {
    if (draft.title.trim().isEmpty) {
      throw ArgumentError.value(draft.title, 'title', '不能为空');
    }
  }

  MedicalRecord _toDomain(MedicalRecordRow row) {
    return MedicalRecord(
      id: row.id,
      catId: row.catId,
      visitAt: DateTime.fromMillisecondsSinceEpoch(row.visitAt),
      title: row.title,
      clinic: row.clinic,
      veterinarian: row.veterinarian,
      diagnosis: row.diagnosis,
      treatment: row.treatment,
      medicationsText: row.medicationsText,
      followUpAt: row.followUpAt == null
          ? null
          : DateTime.fromMillisecondsSinceEpoch(row.followUpAt!),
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
