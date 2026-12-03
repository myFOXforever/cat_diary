import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/cats/domain/cat.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late DriftCatRepository repository;

  setUp(() {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    repository = DriftCatRepository(CatDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('v1 schema 创建全部表、索引并开启外键', () async {
    final tableRows = await database
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .get();
    final tableNames = <String>{
      for (final row in tableRows) row.read<String>('name'),
    };

    expect(
      tableNames,
      containsAll(<String>[
        'cats',
        'food_catalog',
        'feeding_records',
        'water_records',
        'litter_records',
        'weight_records',
        'medications',
        'medication_records',
        'mood_records',
        'environment_records',
        'media_attachments',
        'medical_records',
        'photo_records',
        'daily_notes',
        'reminders',
      ]),
    );

    final indexRows = await database
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'index'")
        .get();
    final indexNames = <String>{
      for (final row in indexRows) row.read<String>('name'),
    };
    expect(
      indexNames,
      containsAll(<String>[
        'idx_feeding_cat_time',
        'idx_water_cat_time',
        'idx_litter_cat_time',
        'idx_weight_cat_time',
        'idx_medicine_cat_time',
        'idx_mood_cat_time',
        'idx_environment_cat_time',
        'idx_media_owner',
        'idx_medical_cat_time',
        'idx_photo_cat_time',
      ]),
    );

    expect(database.schemaVersion, 2);
    final foreignKeys = await database
        .customSelect('PRAGMA foreign_keys')
        .getSingle();
    expect(foreignKeys.read<int>('foreign_keys'), 1);
  });

  test('默认猫咪只会创建一次', () async {
    final first = await repository.ensureDefaultCat();
    final second = await repository.ensureDefaultCat();

    expect(first.name, '小橘');
    expect(second.id, first.id);

    final cats = await database.select(database.cats).get();
    expect(cats, hasLength(1));
  });

  test('档案编辑会持久化并清理空白可选字段', () async {
    final cat = await repository.ensureDefaultCat();

    await repository.updateProfile(
      catId: cat.id,
      name: '  咪咪  ',
      avatarPath: 'media/2026/12/avatar.jpg',
      birthday: DateTime(2021, 5, 3),
      gender: CatGender.female,
      breed: '  中华田园猫  ',
      neutered: true,
      memo: '   ',
    );

    final updated = await repository.getPrimaryCat();
    expect(updated, isNotNull);
    expect(updated!.name, '咪咪');
    expect(updated.avatarPath, 'media/2026/12/avatar.jpg');
    expect(updated.birthday, DateTime(2021, 5, 3));
    expect(updated.gender, CatGender.female);
    expect(updated.breed, '中华田园猫');
    expect(updated.neutered, isTrue);
    expect(updated.memo, isNull);

    final raw = await database.select(database.cats).getSingle();
    expect(raw.avatarPath, 'media/2026/12/avatar.jpg');
    expect(raw.birthday, '2021-05-03');
    expect(raw.gender, 'FEMALE');
  });

  test('归档猫咪后不再出现在当前档案中', () async {
    final cat = await repository.ensureDefaultCat();

    await repository.archiveCat(cat.id);

    expect(await repository.getPrimaryCat(), isNull);
    final raw = await database.select(database.cats).getSingle();
    expect(raw.isArchived, isTrue);
  });

  test('删除猫咪时级联清理食物档案', () async {
    final cat = await repository.ensureDefaultCat();
    await database
        .into(database.foodCatalog)
        .insert(
          FoodCatalogCompanion.insert(
            catId: cat.id,
            foodType: 'DRY_FOOD',
            name: '测试主粮',
            createdAt: DateTime.now().millisecondsSinceEpoch,
          ),
        );

    await (database.delete(
      database.cats,
    )..where((table) => table.id.equals(cat.id))).go();

    expect(await database.select(database.foodCatalog).get(), isEmpty);
  });
}
