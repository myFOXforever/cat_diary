import 'dart:convert';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/litter_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/litter/domain/litter_repository.dart';
import 'package:drift/drift.dart';

class DriftLitterRepository implements LitterRepository {
  const DriftLitterRepository(this._dao);

  final LitterDao _dao;

  @override
  Stream<List<LitterRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<List<LitterRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<LitterRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, LitterDraft draft) {
    final normalized = _normalize(draft);
    return _dao.insert(
      LitterRecordsCompanion.insert(
        catId: catId,
        litterType: _typeToDatabase(normalized.litterType),
        recordedAt: normalized.recordedAt.millisecondsSinceEpoch,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        amountLevel: Value<String?>(_amountToDatabase(normalized.amountLevel)),
        color: Value<String?>(_nullIfBlank(normalized.color)),
        consistency: Value<String?>(
          _consistencyToDatabase(normalized.consistency),
        ),
        abnormalFlagsJson: Value<String?>(
          _abnormalitiesToJson(normalized.abnormalities),
        ),
        note: Value<String?>(_nullIfBlank(normalized.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, LitterDraft draft) async {
    final normalized = _normalize(draft);
    final affected = await _dao.update(
      id,
      LitterRecordsCompanion(
        litterType: Value<String>(_typeToDatabase(normalized.litterType)),
        amountLevel: Value<String?>(_amountToDatabase(normalized.amountLevel)),
        color: Value<String?>(_nullIfBlank(normalized.color)),
        consistency: Value<String?>(
          _consistencyToDatabase(normalized.consistency),
        ),
        abnormalFlagsJson: Value<String?>(
          _abnormalitiesToJson(normalized.abnormalities),
        ),
        recordedAt: Value<int>(normalized.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(normalized.note)),
      ),
    );
    if (affected == 0) {
      throw StateError('排泄记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('排泄记录不存在');
    }
  }

  LitterDraft _normalize(LitterDraft draft) {
    return LitterDraft(
      litterType: draft.litterType,
      amountLevel: draft.amountLevel,
      color: draft.color,
      consistency: draft.litterType == LitterType.urine
          ? null
          : draft.consistency,
      abnormalities: draft.abnormalities,
      recordedAt: draft.recordedAt,
      note: draft.note,
    );
  }

  LitterRecord _toDomain(LitterRecordRow row) {
    return LitterRecord(
      id: row.id,
      catId: row.catId,
      litterType: _typeFromDatabase(row.litterType),
      amountLevel: _amountFromDatabase(row.amountLevel),
      color: row.color,
      consistency: _consistencyFromDatabase(row.consistency),
      abnormalities: _abnormalitiesFromJson(row.abnormalFlagsJson),
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String _typeToDatabase(LitterType type) {
    return switch (type) {
      LitterType.urine => 'URINE',
      LitterType.stool => 'STOOL',
    };
  }

  static LitterType _typeFromDatabase(String value) {
    return value == 'STOOL' ? LitterType.stool : LitterType.urine;
  }

  static String? _amountToDatabase(LitterAmountLevel? level) {
    return switch (level) {
      LitterAmountLevel.small => 'SMALL',
      LitterAmountLevel.normal => 'NORMAL',
      LitterAmountLevel.large => 'LARGE',
      LitterAmountLevel.unknown => 'UNKNOWN',
      null => null,
    };
  }

  static LitterAmountLevel? _amountFromDatabase(String? value) {
    return switch (value) {
      'SMALL' => LitterAmountLevel.small,
      'NORMAL' => LitterAmountLevel.normal,
      'LARGE' => LitterAmountLevel.large,
      'UNKNOWN' => LitterAmountLevel.unknown,
      _ => null,
    };
  }

  static String? _consistencyToDatabase(LitterConsistency? consistency) {
    return switch (consistency) {
      LitterConsistency.formed => 'FORMED',
      LitterConsistency.hard => 'HARD',
      LitterConsistency.soft => 'SOFT',
      LitterConsistency.paste => 'PASTE',
      LitterConsistency.watery => 'WATERY',
      LitterConsistency.unknown => 'UNKNOWN',
      null => null,
    };
  }

  static LitterConsistency? _consistencyFromDatabase(String? value) {
    return switch (value) {
      'FORMED' => LitterConsistency.formed,
      'HARD' => LitterConsistency.hard,
      'SOFT' => LitterConsistency.soft,
      'PASTE' => LitterConsistency.paste,
      'WATERY' => LitterConsistency.watery,
      'UNKNOWN' => LitterConsistency.unknown,
      _ => null,
    };
  }

  static String? _abnormalitiesToJson(List<LitterAbnormality> values) {
    if (values.isEmpty) {
      return null;
    }
    return jsonEncode(values.map((value) => value.name).toList());
  }

  static List<LitterAbnormality> _abnormalitiesFromJson(String? value) {
    if (value == null || value.isEmpty) {
      return const <LitterAbnormality>[];
    }
    try {
      final decoded = jsonDecode(value);
      if (decoded is! List) {
        return const <LitterAbnormality>[];
      }
      return <LitterAbnormality>[
        for (final item in decoded)
          if (item is String)
            ...switch (item) {
              'blood' => <LitterAbnormality>[LitterAbnormality.blood],
              'mucus' => <LitterAbnormality>[LitterAbnormality.mucus],
              'straining' => <LitterAbnormality>[LitterAbnormality.straining],
              'other' => <LitterAbnormality>[LitterAbnormality.other],
              _ => const <LitterAbnormality>[],
            },
      ];
    } on FormatException {
      return const <LitterAbnormality>[];
    }
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
