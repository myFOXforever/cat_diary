import 'package:cat_diary/features/medication/domain/medication_catalog_item.dart';

abstract interface class MedicationCatalogRepository {
  Stream<List<MedicationCatalogItem>> watchAll(int catId);

  Future<MedicationCatalogItem?> getById(int id);

  Future<int> create(int catId, MedicationCatalogDraft draft);

  Future<void> update(int id, MedicationCatalogDraft draft);

  Future<void> delete(int id);
}
