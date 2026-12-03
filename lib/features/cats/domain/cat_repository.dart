import 'package:cat_diary/features/cats/domain/cat.dart';

abstract interface class CatRepository {
  /// 当前第一版只展示一只猫，但数据模型保留多猫能力。
  Stream<Cat?> watchPrimaryCat();

  Stream<List<Cat>> watchActiveCats();

  Future<Cat?> getPrimaryCat();

  /// 首次启动时保证有一只可编辑的默认猫咪。
  Future<Cat> ensureDefaultCat();

  Future<Cat> createCat(String name);

  Future<void> updateProfile({
    required int catId,
    required String name,
    required String? avatarPath,
    required DateTime? birthday,
    required CatGender? gender,
    required String? breed,
    required bool? neutered,
    required String? memo,
  });

  /// 软归档，历史记录保留。
  Future<void> archiveCat(int catId);
}
