import 'package:cat_diary/core/database/daos/food_catalog_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/feeding/data/drift_food_catalog_repository.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_item.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final foodCatalogRepositoryProvider = Provider<FoodCatalogRepository>((ref) {
  return DriftFoodCatalogRepository(
    FoodCatalogDao(ref.watch(appDatabaseProvider)),
  );
});

final foodCatalogItemsProvider = StreamProvider<List<FoodCatalogItem>>((ref) {
  final catId = ref.watch(primaryCatProvider).value?.id;
  if (catId == null) {
    return Stream<List<FoodCatalogItem>>.value(const <FoodCatalogItem>[]);
  }
  return ref.watch(foodCatalogRepositoryProvider).watchAll(catId);
});
