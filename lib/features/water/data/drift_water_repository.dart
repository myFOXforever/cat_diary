import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/water_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/water/domain/water_repository.dart';
import 'package:drift/drift.dart';

class DriftWaterRepository implements WaterRepository {
  const DriftWaterRepository(this._dao);

  final WaterDao _dao;

  @override
  Stream<List<WaterRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<List<WaterRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<WaterRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, WaterDraft draft) {
    _validate(draft);
    return _dao.insert(
      WaterRecordsCompanion.insert(
        catId: catId,
        source: Value<String>(_sourceToDatabase(draft.source)),
        measured: Value<bool>(draft.measured),
        amountMl: Value<double?>(draft.amountMl),
        recordedAt: draft.recordedAt.millisecondsSinceEpoch,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, WaterDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      WaterRecordsCompanion(
        source: Value<String>(_sourceToDatabase(draft.source)),
        measured: Value<bool>(draft.measured),
        amountMl: Value<double?>(draft.amountMl),
        recordedAt: Value<int>(draft.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
    if (affected == 0) {
      throw StateError('饮水记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('饮水记录不存在');
    }
  }

  void _validate(WaterDraft draft) {
    if (draft.amountMl != null && draft.amountMl! < 0) {
      throw ArgumentError.value(draft.amountMl, 'amountMl', '不能为负数');
    }
    if (draft.measured && draft.amountMl == null) {
      throw ArgumentError('标记为已测量时必须填写饮水量');
    }
  }

  WaterRecord _toDomain(WaterRecordRow row) {
    return WaterRecord(
      id: row.id,
      catId: row.catId,
      amountMl: row.amountMl,
      source: _sourceFromDatabase(row.source),
      measured: row.measured,
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String _sourceToDatabase(WaterSource source) {
    return switch (source) {
      WaterSource.direct => 'DIRECT',
      WaterSource.wetFood => 'WET_FOOD',
      WaterSource.other => 'OTHER',
    };
  }

  static WaterSource _sourceFromDatabase(String value) {
    return switch (value) {
      'WET_FOOD' => WaterSource.wetFood,
      'OTHER' => WaterSource.other,
      _ => WaterSource.direct,
    };
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
