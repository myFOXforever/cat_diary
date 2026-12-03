import 'package:cat_diary/features/feeding/domain/food_catalog_item.dart';

abstract interface class FoodCatalogRepository {
  Stream<List<FoodCatalogItem>> watchAll(int catId);

  Future<FoodCatalogItem?> getById(int id);

  Future<int> create(int catId, FoodCatalogDraft draft);

  Future<void> update(int id, FoodCatalogDraft draft);

  Future<void> delete(int id);
}
