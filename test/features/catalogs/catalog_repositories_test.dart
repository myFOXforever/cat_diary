import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/feeding_dao.dart';
import 'package:cat_diary/core/database/daos/food_catalog_dao.dart';
import 'package:cat_diary/core/database/daos/medication_catalog_dao.dart';
import 'package:cat_diary/core/database/daos/medication_dao.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/feeding/data/drift_feeding_repository.dart';
import 'package:cat_diary/features/feeding/data/drift_food_catalog_repository.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_item.dart';
import 'package:cat_diary/features/medication/data/drift_medication_catalog_repository.dart';
import 'package:cat_diary/features/medication/data/drift_medication_repository.dart';
import 'package:cat_diary/features/medication/domain/medication_catalog_item.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late int catId;
  late DriftFoodCatalogRepository foodCatalog;
  late DriftMedicationCatalogRepository medicationCatalog;
  late DriftFeedingRepository feeding;
  late DriftMedicationRepository medication;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    foodCatalog = DriftFoodCatalogRepository(FoodCatalogDao(database));
    medicationCatalog = DriftMedicationCatalogRepository(
      MedicationCatalogDao(database),
    );
    feeding = DriftFeedingRepository(FeedingDao(database));
    medication = DriftMedicationRepository(MedicationDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('食物档案支持增改查删', () async {
    final id = await foodCatalog.create(
      catId,
      const FoodCatalogDraft(
        foodType: FoodType.dryFood,
        name: '日常主粮',
        brand: '测试品牌',
        flavor: '鸡肉',
        packageSizeG: 400,
        memo: '适口性好',
      ),
    );

    var items = await foodCatalog.watchAll(catId).first;
    expect(items, hasLength(1));
    expect(items.single.name, '日常主粮');
    expect(items.single.packageSizeG, 400);

    await foodCatalog.update(
      id,
      const FoodCatalogDraft(
        foodType: FoodType.can,
        name: '晚餐罐头',
        packageSizeG: 85,
      ),
    );
    final updated = await foodCatalog.getById(id);
    expect(updated!.foodType, FoodType.can);
    expect(updated.name, '晚餐罐头');
    expect(updated.brand, isNull);

    await foodCatalog.delete(id);
    expect(await foodCatalog.getById(id), isNull);
  });

  test('删除食物档案时喂食记录保留快照并解除关联', () async {
    final foodId = await foodCatalog.create(
      catId,
      const FoodCatalogDraft(
        foodType: FoodType.dryFood,
        name: '主粮',
        brand: '品牌A',
      ),
    );
    final recordId = await feeding.create(
      catId,
      FeedingDraft(
        foodType: FoodType.dryFood,
        foodId: foodId,
        foodName: '主粮',
        brand: '品牌A',
        consumedKnown: false,
        recordedAt: DateTime(2026, 12, 3, 8),
      ),
    );

    await foodCatalog.delete(foodId);

    final record = await feeding.getById(recordId);
    expect(record!.foodId, isNull);
    expect(record.foodName, '主粮');
    expect(record.brand, '品牌A');
  });

  test('药品档案支持 CRUD，删除后用药记录保留快照', () async {
    final medicationId = await medicationCatalog.create(
      catId,
      const MedicationCatalogDraft(
        name: '体内驱虫药',
        strength: '10mg/片',
        defaultDose: '半片',
        route: '口服',
        instructions: '饭后服用',
        prescribingVet: '测试医院',
      ),
    );

    var items = await medicationCatalog.watchAll(catId).first;
    expect(items, hasLength(1));
    expect(items.single.defaultDose, '半片');

    await medicationCatalog.update(
      medicationId,
      const MedicationCatalogDraft(name: '体内驱虫药', strength: '12mg/片'),
    );
    final updated = await medicationCatalog.getById(medicationId);
    expect(updated!.strength, '12mg/片');
    expect(updated.prescribingVet, isNull);

    final recordId = await medication.create(
      catId,
      MedicationDraft(
        medicationName: '体内驱虫药',
        medicationId: medicationId,
        status: MedicationStatus.done,
        recordedAt: DateTime(2026, 12, 3, 9),
      ),
    );

    await medicationCatalog.delete(medicationId);
    final record = await medication.getById(recordId);
    expect(record!.medicationId, isNull);
    expect(record.medicationName, '体内驱虫药');
    expect(await medicationCatalog.getById(medicationId), isNull);
  });

  test('档案名称不能为空', () {
    expect(
      () => foodCatalog.create(
        catId,
        const FoodCatalogDraft(foodType: FoodType.dryFood, name: '  '),
      ),
      throwsArgumentError,
    );
    expect(
      () => medicationCatalog.create(
        catId,
        const MedicationCatalogDraft(name: ''),
      ),
      throwsArgumentError,
    );
  });
}
