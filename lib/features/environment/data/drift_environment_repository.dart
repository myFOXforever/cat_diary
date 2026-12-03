import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/environment_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/environment/domain/environment_record.dart';
import 'package:cat_diary/features/environment/domain/environment_repository.dart';
import 'package:drift/drift.dart';

class DriftEnvironmentRepository implements EnvironmentRepository {
  const DriftEnvironmentRepository(this._dao);

  final EnvironmentDao _dao;

  @override
  Stream<List<EnvironmentRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<List<EnvironmentRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<EnvironmentRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, EnvironmentDraft draft) {
    _validate(draft);
    return _dao.insert(
      EnvironmentRecordsCompanion.insert(
        catId: catId,
        source: Value<String>(_sourceToDatabase(draft.source)),
        recordedAt: draft.recordedAt.millisecondsSinceEpoch,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        temperatureC: Value<double?>(draft.temperatureC),
        humidityPct: Value<double?>(draft.humidityPct),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, EnvironmentDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      EnvironmentRecordsCompanion(
        temperatureC: Value<double?>(draft.temperatureC),
        humidityPct: Value<double?>(draft.humidityPct),
        source: Value<String>(_sourceToDatabase(draft.source)),
        recordedAt: Value<int>(draft.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
    if (affected == 0) {
      throw StateError('环境记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('环境记录不存在');
    }
  }

  void _validate(EnvironmentDraft draft) {
    if (draft.temperatureC == null && draft.humidityPct == null) {
      throw ArgumentError('温度和湿度至少记录一项');
    }
    if (draft.temperatureC != null &&
        (draft.temperatureC! < -50 || draft.temperatureC! > 80)) {
      throw ArgumentError.value(draft.temperatureC, 'temperatureC', '温度超出合理范围');
    }
    if (draft.humidityPct != null &&
        (draft.humidityPct! < 0 || draft.humidityPct! > 100)) {
      throw ArgumentError.value(
        draft.humidityPct,
        'humidityPct',
        '湿度必须在 0 到 100 之间',
      );
    }
  }

  EnvironmentRecord _toDomain(EnvironmentRecordRow row) {
    return EnvironmentRecord(
      id: row.id,
      catId: row.catId,
      temperatureC: row.temperatureC,
      humidityPct: row.humidityPct,
      source: _sourceFromDatabase(row.source),
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String _sourceToDatabase(EnvironmentSource source) {
    return switch (source) {
      EnvironmentSource.manual => 'MANUAL',
      EnvironmentSource.sensor => 'SENSOR',
      EnvironmentSource.weather => 'WEATHER',
      EnvironmentSource.other => 'OTHER',
    };
  }

  static EnvironmentSource _sourceFromDatabase(String value) {
    return switch (value) {
      'SENSOR' => EnvironmentSource.sensor,
      'WEATHER' => EnvironmentSource.weather,
      'OTHER' => EnvironmentSource.other,
      _ => EnvironmentSource.manual,
    };
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
