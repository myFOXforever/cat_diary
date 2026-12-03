import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/medication_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:cat_diary/features/medication/domain/medication_repository.dart';
import 'package:drift/drift.dart';

class DriftMedicationRepository implements MedicationRepository {
  const DriftMedicationRepository(this._dao);

  final MedicationDao _dao;

  @override
  Stream<List<MedicationRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<List<MedicationRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<MedicationRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, MedicationDraft draft) {
    _validate(draft);
    return _dao.insert(
      MedicationRecordsCompanion.insert(
        catId: catId,
        medicationNameSnapshot: draft.medicationName.trim(),
        medicationId: Value<int?>(draft.medicationId),
        recordedAt: draft.recordedAt.millisecondsSinceEpoch,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        doseValue: Value<double?>(draft.doseValue),
        doseUnit: Value<String?>(_nullIfBlank(draft.doseUnit)),
        route: Value<String?>(_nullIfBlank(draft.route)),
        status: Value<String>(_statusToDatabase(draft.status)),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, MedicationDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      MedicationRecordsCompanion(
        medicationNameSnapshot: Value<String>(draft.medicationName.trim()),
        medicationId: Value<int?>(draft.medicationId),
        doseValue: Value<double?>(draft.doseValue),
        doseUnit: Value<String?>(_nullIfBlank(draft.doseUnit)),
        route: Value<String?>(_nullIfBlank(draft.route)),
        status: Value<String>(_statusToDatabase(draft.status)),
        recordedAt: Value<int>(draft.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
    if (affected == 0) {
      throw StateError('用药记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('用药记录不存在');
    }
  }

  void _validate(MedicationDraft draft) {
    if (draft.medicationName.trim().isEmpty) {
      throw ArgumentError.value(draft.medicationName, 'medicationName', '不能为空');
    }
    if (draft.doseValue != null && draft.doseValue! < 0) {
      throw ArgumentError.value(draft.doseValue, 'doseValue', '不能为负数');
    }
  }

  MedicationRecord _toDomain(MedicationRecordRow row) {
    return MedicationRecord(
      id: row.id,
      catId: row.catId,
      medicationId: row.medicationId,
      medicationName: row.medicationNameSnapshot,
      doseValue: row.doseValue,
      doseUnit: row.doseUnit,
      route: row.route,
      status: _statusFromDatabase(row.status),
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String _statusToDatabase(MedicationStatus status) {
    return switch (status) {
      MedicationStatus.done => 'DONE',
      MedicationStatus.skipped => 'SKIPPED',
      MedicationStatus.pending => 'PENDING',
    };
  }

  static MedicationStatus _statusFromDatabase(String value) {
    return switch (value) {
      'SKIPPED' => MedicationStatus.skipped,
      'PENDING' => MedicationStatus.pending,
      _ => MedicationStatus.done,
    };
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
