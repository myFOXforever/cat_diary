import 'package:cat_diary/features/feeding/domain/feeding_record.dart';

class FoodCatalogItem {
  const FoodCatalogItem({
    required this.id,
    required this.catId,
    required this.foodType,
    required this.name,
    required this.createdAt,
    this.brand,
    this.flavor,
    this.packageSizeG,
    this.memo,
  });

  final int id;
  final int catId;
  final FoodType foodType;
  final String? brand;
  final String name;
  final String? flavor;
  final double? packageSizeG;
  final String? memo;
  final DateTime createdAt;
}

class FoodCatalogDraft {
  const FoodCatalogDraft({
    required this.foodType,
    required this.name,
    this.brand,
    this.flavor,
    this.packageSizeG,
    this.memo,
  });

  final FoodType foodType;
  final String? brand;
  final String name;
  final String? flavor;
  final double? packageSizeG;
  final String? memo;
}
