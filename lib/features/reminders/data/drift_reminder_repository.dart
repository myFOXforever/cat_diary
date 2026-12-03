import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/reminder_dao.dart';
import 'package:cat_diary/features/reminders/domain/reminder.dart';
import 'package:cat_diary/features/reminders/domain/reminder_repository.dart';
import 'package:drift/drift.dart';

class DriftReminderRepository implements ReminderRepository {
  const DriftReminderRepository(this._dao);

  final ReminderDao _dao;

  @override
  Stream<List<Reminder>> watchAll(int catId) {
    return _dao
        .watchAll(catId)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<Reminder?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<List<Reminder>> getEnabledReminders() async {
    final rows = await _dao.getEnabled();
    return rows.map(_toDomain).toList(growable: false);
  }

  @override
  Future<int> create(int catId, ReminderDraft draft) {
    _validate(draft);
    return _dao.insert(
      RemindersCompanion.insert(
        catId: catId,
        reminderType: draft.type.databaseValue,
        title: draft.title.trim(),
        hour: draft.hour,
        minute: draft.minute,
        createdAt: DateTime.now().millisecondsSinceEpoch,
        detail: Value<String?>(_nullIfBlank(draft.detail)),
        weekdaysMask: Value<int>(draft.weekdaysMask),
        enabled: Value<bool>(draft.enabled),
      ),
    );
  }

  @override
  Future<void> update(int id, ReminderDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      RemindersCompanion(
        reminderType: Value<String>(draft.type.databaseValue),
        title: Value<String>(draft.title.trim()),
        detail: Value<String?>(_nullIfBlank(draft.detail)),
        hour: Value<int>(draft.hour),
        minute: Value<int>(draft.minute),
        weekdaysMask: Value<int>(draft.weekdaysMask),
        enabled: Value<bool>(draft.enabled),
      ),
    );
    if (affected == 0) {
      throw StateError('提醒不存在');
    }
  }

  @override
  Future<void> setEnabled(int id, bool enabled) async {
    final affected = await _dao.update(
      id,
      RemindersCompanion(enabled: Value<bool>(enabled)),
    );
    if (affected == 0) {
      throw StateError('提醒不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('提醒不存在');
    }
  }

  void _validate(ReminderDraft draft) {
    if (draft.title.trim().isEmpty) {
      throw ArgumentError.value(draft.title, 'title', '不能为空');
    }
    if (draft.hour < 0 || draft.hour > 23) {
      throw ArgumentError.value(draft.hour, 'hour', '必须在 0 到 23 之间');
    }
    if (draft.minute < 0 || draft.minute > 59) {
      throw ArgumentError.value(draft.minute, 'minute', '必须在 0 到 59 之间');
    }
    if (draft.weekdaysMask & ReminderWeekdays.all == 0) {
      throw ArgumentError('至少选择一天');
    }
  }

  Reminder _toDomain(ReminderRow row) {
    return Reminder(
      id: row.id,
      catId: row.catId,
      type: ReminderType.fromDatabase(row.reminderType),
      title: row.title,
      detail: row.detail,
      hour: row.hour,
      minute: row.minute,
      weekdaysMask: row.weekdaysMask,
      enabled: row.enabled,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
