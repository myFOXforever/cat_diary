/// 猫咪性别；null 表示尚未填写。
enum CatGender { male, female }

/// 猫咪档案领域模型，不依赖 Drift 或 Flutter。
class Cat {
  const Cat({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.isArchived,
    this.avatarPath,
    this.birthday,
    this.gender,
    this.breed,
    this.neutered,
    this.memo,
  });

  final int id;
  final String name;
  final String? avatarPath;
  final DateTime? birthday;
  final CatGender? gender;
  final String? breed;
  final bool? neutered;
  final String? memo;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isArchived;
}
