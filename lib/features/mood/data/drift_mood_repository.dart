import 'dart:convert';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/mood_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/mood/domain/mood_repository.dart';
import 'package:drift/drift.dart';

class DriftMoodRepository implements MoodRepository {
  const DriftMoodRepository(this._dao);

  final MoodDao _dao;

  @override
  Stream<List<MoodRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<List<MoodRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<MoodRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, MoodDraft draft) {
    _validate(draft);
    return _dao.insert(
      MoodRecordsCompanion.insert(
        catId: catId,
        recordedAt: draft.recordedAt.millisecondsSinceEpoch,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        moodLevel: Value<int?>(draft.moodLevel),
        appetiteLevel: Value<String?>(_appetiteToDatabase(draft.appetiteLevel)),
        activityLevel: Value<String?>(_activityToDatabase(draft.activityLevel)),
        symptomsJson: Value<String?>(_symptomsToJson(draft.symptoms)),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, MoodDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      MoodRecordsCompanion(
        moodLevel: Value<int?>(draft.moodLevel),
        appetiteLevel: Value<String?>(_appetiteToDatabase(draft.appetiteLevel)),
        activityLevel: Value<String?>(_activityToDatabase(draft.activityLevel)),
        symptomsJson: Value<String?>(_symptomsToJson(draft.symptoms)),
        recordedAt: Value<int>(draft.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
    if (affected == 0) {
      throw StateError('精神状态记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('精神状态记录不存在');
    }
  }

  void _validate(MoodDraft draft) {
    if (draft.moodLevel != null &&
        (draft.moodLevel! < 1 || draft.moodLevel! > 5)) {
      throw ArgumentError.value(draft.moodLevel, 'moodLevel', '必须在 1 到 5 之间');
    }
  }

  MoodRecord _toDomain(MoodRecordRow row) {
    return MoodRecord(
      id: row.id,
      catId: row.catId,
      moodLevel: row.moodLevel,
      appetiteLevel: _appetiteFromDatabase(row.appetiteLevel),
      activityLevel: _activityFromDatabase(row.activityLevel),
      symptoms: _symptomsFromJson(row.symptomsJson),
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String? _appetiteToDatabase(AppetiteLevel? value) {
    return switch (value) {
      AppetiteLevel.increased => 'INCREASED',
      AppetiteLevel.normal => 'NORMAL',
      AppetiteLevel.decreased => 'DECREASED',
      AppetiteLevel.refused => 'REFUSED',
      null => null,
    };
  }

  static AppetiteLevel? _appetiteFromDatabase(String? value) {
    return switch (value) {
      'INCREASED' => AppetiteLevel.increased,
      'NORMAL' => AppetiteLevel.normal,
      'DECREASED' => AppetiteLevel.decreased,
      'REFUSED' => AppetiteLevel.refused,
      _ => null,
    };
  }

  static String? _activityToDatabase(ActivityLevel? value) {
    return switch (value) {
      ActivityLevel.veryActive => 'VERY_ACTIVE',
      ActivityLevel.active => 'ACTIVE',
      ActivityLevel.normal => 'NORMAL',
      ActivityLevel.quiet => 'QUIET',
      ActivityLevel.low => 'LOW',
      null => null,
    };
  }

  static ActivityLevel? _activityFromDatabase(String? value) {
    return switch (value) {
      'VERY_ACTIVE' => ActivityLevel.veryActive,
      'ACTIVE' => ActivityLevel.active,
      'NORMAL' => ActivityLevel.normal,
      'QUIET' => ActivityLevel.quiet,
      'LOW' => ActivityLevel.low,
      _ => null,
    };
  }

  static String? _symptomsToJson(List<MoodSymptom> symptoms) {
    if (symptoms.isEmpty) {
      return null;
    }
    return jsonEncode(symptoms.map((symptom) => symptom.name).toList());
  }

  static List<MoodSymptom> _symptomsFromJson(String? value) {
    if (value == null || value.isEmpty) {
      return const <MoodSymptom>[];
    }
    try {
      final decoded = jsonDecode(value);
      if (decoded is! List) {
        return const <MoodSymptom>[];
      }
      return <MoodSymptom>[
        for (final item in decoded)
          if (item is String)
            ...switch (item) {
              'vomiting' => <MoodSymptom>[MoodSymptom.vomiting],
              'diarrhea' => <MoodSymptom>[MoodSymptom.diarrhea],
              'sneezing' => <MoodSymptom>[MoodSymptom.sneezing],
              'coughing' => <MoodSymptom>[MoodSymptom.coughing],
              'itching' => <MoodSymptom>[MoodSymptom.itching],
              'other' => <MoodSymptom>[MoodSymptom.other],
              _ => const <MoodSymptom>[],
            },
      ];
    } on FormatException {
      return const <MoodSymptom>[];
    }
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
