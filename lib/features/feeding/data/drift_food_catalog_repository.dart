import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/food_catalog_dao.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_item.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_repository.dart';
import 'package:drift/drift.dart';

class DriftFoodCatalogRepository implements FoodCatalogRepository {
  const DriftFoodCatalogRepository(this._dao);

  final FoodCatalogDao _dao;

  @override
  Stream<List<FoodCatalogItem>> watchAll(int catId) {
    return _dao
        .watchAll(catId)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<FoodCatalogItem?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, FoodCatalogDraft draft) {
    _validate(draft);
    return _dao.insert(
      FoodCatalogCompanion.insert(
        catId: catId,
        foodType: _foodTypeToDatabase(draft.foodType),
        name: draft.name.trim(),
        createdAt: DateTime.now().millisecondsSinceEpoch,
        brand: Value<String?>(_nullIfBlank(draft.brand)),
        flavor: Value<String?>(_nullIfBlank(draft.flavor)),
        packageSizeG: Value<double?>(draft.packageSizeG),
        memo: Value<String?>(_nullIfBlank(draft.memo)),
      ),
    );
  }

  @override
  Future<void> update(int id, FoodCatalogDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      FoodCatalogCompanion(
        foodType: Value<String>(_foodTypeToDatabase(draft.foodType)),
        name: Value<String>(draft.name.trim()),
        brand: Value<String?>(_nullIfBlank(draft.brand)),
        flavor: Value<String?>(_nullIfBlank(draft.flavor)),
        packageSizeG: Value<double?>(draft.packageSizeG),
        memo: Value<String?>(_nullIfBlank(draft.memo)),
      ),
    );
    if (affected == 0) {
      throw StateError('食物档案不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('食物档案不存在');
    }
  }

  void _validate(FoodCatalogDraft draft) {
    if (draft.name.trim().isEmpty) {
      throw ArgumentError.value(draft.name, 'name', '不能为空');
    }
    if (draft.packageSizeG != null && draft.packageSizeG! < 0) {
      throw ArgumentError.value(draft.packageSizeG, 'packageSizeG', '不能为负数');
    }
  }

  FoodCatalogItem _toDomain(FoodCatalogRow row) {
    return FoodCatalogItem(
      id: row.id,
      catId: row.catId,
      foodType: _foodTypeFromDatabase(row.foodType),
      brand: row.brand,
      name: row.name,
      flavor: row.flavor,
      packageSizeG: row.packageSizeG,
      memo: row.memo,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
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
