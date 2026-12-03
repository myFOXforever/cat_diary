enum FoodType { dryFood, treat, can, pouch, freezeDried, other }

class FeedingRecord {
  const FeedingRecord({
    required this.id,
    required this.catId,
    required this.foodType,
    required this.consumedKnown,
    required this.recordedAt,
    required this.createdAt,
    required this.updatedAt,
    this.foodId,
    this.brand,
    this.foodName,
    this.offeredG,
    this.leftoverG,
    this.consumedG,
    this.note,
  });

  final int id;
  final int catId;
  final int? foodId;
  final FoodType foodType;
  final String? brand;
  final String? foodName;
  final double? offeredG;
  final double? leftoverG;
  final double? consumedG;

  /// false 时 [consumedG] 保持 null，绝不能用投放量代替。
  final bool consumedKnown;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class FeedingDraft {
  const FeedingDraft({
    required this.foodType,
    required this.consumedKnown,
    required this.recordedAt,
    this.foodId,
    this.brand,
    this.foodName,
    this.offeredG,
    this.leftoverG,
    this.consumedG,
    this.note,
  });

  final FoodType foodType;
  final int? foodId;
  final String? brand;
  final String? foodName;
  final double? offeredG;
  final double? leftoverG;
  final double? consumedG;
  final bool consumedKnown;
  final DateTime recordedAt;
  final String? note;
}
