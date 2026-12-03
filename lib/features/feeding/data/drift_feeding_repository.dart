import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/feeding_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/feeding/domain/feeding_repository.dart';
import 'package:drift/drift.dart';

class DriftFeedingRepository implements FeedingRepository {
  const DriftFeedingRepository(this._dao);

  final FeedingDao _dao;

  @override
  Stream<List<FeedingRecord>> watchForDay(int catId, DateTime day) {
    return _dao
        .watchForDay(catId, day)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Stream<List<FeedingRecord>> watchRange(int catId, DayRange range) {
    return _dao
        .watchInRange(catId, range)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<FeedingRecord?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, FeedingDraft draft) {
    _validate(draft);
    final now = DateTime.now().millisecondsSinceEpoch;
    return _dao.insert(
      FeedingRecordsCompanion.insert(
        catId: catId,
        foodType: _foodTypeToDatabase(draft.foodType),
        foodId: Value<int?>(draft.foodId),
        recordedAt: draft.recordedAt.millisecondsSinceEpoch,
        createdAt: now,
        updatedAt: now,
        brandSnapshot: Value<String?>(_nullIfBlank(draft.brand)),
        foodNameSnapshot: Value<String?>(_nullIfBlank(draft.foodName)),
        offeredG: Value<double?>(draft.offeredG),
        leftoverG: Value<double?>(draft.leftoverG),
        consumedG: Value<double?>(draft.consumedG),
        consumedKnown: Value<bool>(draft.consumedKnown),
        note: Value<String?>(_nullIfBlank(draft.note)),
      ),
    );
  }

  @override
  Future<void> update(int id, FeedingDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      FeedingRecordsCompanion(
        foodType: Value<String>(_foodTypeToDatabase(draft.foodType)),
        foodId: Value<int?>(draft.foodId),
        brandSnapshot: Value<String?>(_nullIfBlank(draft.brand)),
        foodNameSnapshot: Value<String?>(_nullIfBlank(draft.foodName)),
        offeredG: Value<double?>(draft.offeredG),
        leftoverG: Value<double?>(draft.leftoverG),
        consumedG: Value<double?>(draft.consumedG),
        consumedKnown: Value<bool>(draft.consumedKnown),
        recordedAt: Value<int>(draft.recordedAt.millisecondsSinceEpoch),
        note: Value<String?>(_nullIfBlank(draft.note)),
        updatedAt: Value<int>(DateTime.now().millisecondsSinceEpoch),
      ),
    );
    if (affected == 0) {
      throw StateError('饮食记录不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('饮食记录不存在');
    }
  }

  void _validate(FeedingDraft draft) {
    _requireNonNegative('offeredG', draft.offeredG);
    _requireNonNegative('leftoverG', draft.leftoverG);
    _requireNonNegative('consumedG', draft.consumedG);
    if (!draft.consumedKnown && draft.consumedG != null) {
      throw ArgumentError('摄入量未知时 consumedG 必须为 null');
    }
    if (draft.consumedKnown && draft.consumedG == null) {
      throw ArgumentError('标记摄入量已知时必须提供 consumedG');
    }
    if (draft.offeredG != null &&
        draft.leftoverG != null &&
        draft.leftoverG! > draft.offeredG!) {
      throw ArgumentError('剩余量不能大于投放量');
    }
  }

  static void _requireNonNegative(String field, double? value) {
    if (value != null && value < 0) {
      throw ArgumentError.value(value, field, '不能为负数');
    }
  }

  FeedingRecord _toDomain(FeedingRecordRow row) {
    return FeedingRecord(
      id: row.id,
      catId: row.catId,
      foodId: row.foodId,
      foodType: _foodTypeFromDatabase(row.foodType),
      brand: row.brandSnapshot,
      foodName: row.foodNameSnapshot,
      offeredG: row.offeredG,
      leftoverG: row.leftoverG,
      consumedG: row.consumedG,
      consumedKnown: row.consumedKnown,
      recordedAt: DateTime.fromMillisecondsSinceEpoch(row.recordedAt),
      note: row.note,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(row.updatedAt),
    );
  }

  static String _foodTypeToDatabase(FoodType type) {
    return switch (type) {
      FoodType.dryFood => 'DRY_FOOD',
      FoodType.treat => 'TREAT',
      FoodType.can => 'CAN',
      FoodType.pouch => 'POUCH',
      FoodType.freezeDried => 'FREEZE_DRIED',
      FoodType.other => 'OTHER',
    };
  }

  static FoodType _foodTypeFromDatabase(String value) {
    return switch (value) {
      'DRY_FOOD' => FoodType.dryFood,
      'TREAT' => FoodType.treat,
      'CAN' => FoodType.can,
      'POUCH' => FoodType.pouch,
      'FREEZE_DRIED' => FoodType.freezeDried,
      _ => FoodType.other,
    };
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
