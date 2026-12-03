import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/cats/domain/cat.dart';
import 'package:cat_diary/features/cats/domain/cat_repository.dart';
import 'package:drift/drift.dart';

class DriftCatRepository implements CatRepository {
  const DriftCatRepository(this._dao);

  final CatDao _dao;

  static const String defaultCatName = '小橘';

  @override
  Stream<Cat?> watchPrimaryCat() {
    return _dao.watchPrimaryCat().map(_toDomainOrNull);
  }

  @override
  Stream<List<Cat>> watchActiveCats() {
    return _dao.watchActiveCats().map(
      (rows) => rows.map(_toDomain).toList(growable: false),
    );
  }

  @override
  Future<Cat?> getPrimaryCat() async {
    final row = await _dao.getPrimaryCat();
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<Cat> ensureDefaultCat() async {
    final existing = await _dao.getPrimaryCat();
    if (existing != null) {
      return _toDomain(existing);
    }

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final id = await _dao.insertCat(
      CatsCompanion.insert(
        name: defaultCatName,
        createdAt: nowMs,
        updatedAt: nowMs,
      ),
    );
    final created = await _dao.getCatById(id);
    if (created == null) {
      throw StateError('默认猫咪创建失败');
    }
    return _toDomain(created);
  }

  @override
  Future<Cat> createCat(String name) async {
    final normalized = name.trim();
    if (normalized.isEmpty) {
      throw ArgumentError.value(name, 'name', '猫咪名字不能为空');
    }
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final id = await _dao.insertCat(
      CatsCompanion.insert(
        name: normalized,
        createdAt: nowMs,
        updatedAt: nowMs,
      ),
    );
    final created = await _dao.getCatById(id);
    if (created == null) {
      throw StateError('猫咪创建失败');
    }
    return _toDomain(created);
  }

  @override
  Future<void> updateProfile({
    required int catId,
    required String name,
    required String? avatarPath,
    required DateTime? birthday,
    required CatGender? gender,
    required String? breed,
    required bool? neutered,
    required String? memo,
  }) async {
    final normalizedName = name.trim();
    if (normalizedName.isEmpty) {
      throw ArgumentError.value(name, 'name', '猫咪名字不能为空');
    }

    final affected = await _dao.updateCat(
      catId,
      CatsCompanion(
        name: Value<String>(normalizedName),
        avatarPath: Value<String?>(_nullIfBlank(avatarPath)),
        birthday: Value<String?>(
          birthday == null ? null : AppDates.isoDay(birthday),
        ),
        gender: Value<String?>(_genderToDatabase(gender)),
        breed: Value<String?>(_nullIfBlank(breed)),
        neutered: Value<bool?>(neutered),
        memo: Value<String?>(_nullIfBlank(memo)),
        updatedAt: Value<int>(DateTime.now().millisecondsSinceEpoch),
      ),
    );
    if (affected == 0) {
      throw StateError('猫咪档案不存在');
    }
  }

  @override
  Future<void> archiveCat(int catId) async {
    final affected = await _dao.archiveCat(
      catId,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    );
    if (affected == 0) {
      throw StateError('猫咪档案不存在');
    }
  }

  Cat? _toDomainOrNull(CatRow? row) {
    return row == null ? null : _toDomain(row);
  }

  Cat _toDomain(CatRow row) {
    return Cat(
      id: row.id,
      name: row.name,
      avatarPath: row.avatarPath,
      birthday: _parseBirthday(row.birthday),
      gender: _genderFromDatabase(row.gender),
      breed: row.breed,
      neutered: row.neutered,
      memo: row.memo,
      createdAt: DateTime.fromMillisecondsSinceEpoch(
        row.createdAt,
        isUtc: true,
      ).toLocal(),
      updatedAt: DateTime.fromMillisecondsSinceEpoch(
        row.updatedAt,
        isUtc: true,
      ).toLocal(),
      isArchived: row.isArchived,
    );
  }

  static DateTime? _parseBirthday(String? value) {
    if (value == null || value.isEmpty) {
      return null;
    }
    final parsed = DateTime.tryParse(value);
    if (parsed == null) {
      return null;
    }
    return DateTime(parsed.year, parsed.month, parsed.day);
  }

  static CatGender? _genderFromDatabase(String? value) {
    return switch (value?.toUpperCase()) {
      'MALE' => CatGender.male,
      'FEMALE' => CatGender.female,
      _ => null,
    };
  }

  static String? _genderToDatabase(CatGender? gender) {
    return switch (gender) {
      CatGender.male => 'MALE',
      CatGender.female => 'FEMALE',
      null => null,
    };
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
