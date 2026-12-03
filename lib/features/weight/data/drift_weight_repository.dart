import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:cat_diary/features/weight/domain/weight_repository.dart';
import 'package:drift/drift.dart';

class DriftWeightRepository implements WeightRepository {
  const DriftWeightRepository(this._dao);

  final WeightDao _dao;

  @override
  Stream<List<WeightRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<WeightRecord?> watchLatestUpTo(int catId, DateTime day) {
    return _dao
        .watchLatestUpTo(catId, day)
        .map((row) => row == null ? null : _toDomain(row));
  }

  @override
  Stream<List<WeightRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<WeightRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, WeightDraft draft) {
    _validate(draft.weightKg);
    return _dao.insert(
      WeightRecordsCompanion.insert(
        catId: catId,
        weightKg: draft.weightKg,
        recordedAt: draft.recordedAt.millisecondsSinceEpoch,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, WeightDraft draft) async {
    _validate(draft.weightKg);
    final affected = await _dao.update(
      id,
      WeightRecordsCompanion(
        weightKg: Value<double>(draft.weightKg),
        recordedAt: Value<int>(draft.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
    if (affected == 0) {
      throw StateError('体重记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('体重记录不存在');
    }
  }

  void _validate(double weightKg) {
    if (!weightKg.isFinite || weightKg <= 0) {
      throw ArgumentError.value(weightKg, 'weightKg', '体重必须大于 0');
    }
  }

  WeightRecord _toDomain(WeightRecordRow row) {
    return WeightRecord(
      id: row.id,
      catId: row.catId,
      weightKg: row.weightKg,
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
