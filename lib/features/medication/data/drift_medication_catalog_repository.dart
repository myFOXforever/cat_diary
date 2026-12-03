import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/medication_catalog_dao.dart';
import 'package:cat_diary/features/medication/domain/medication_catalog_item.dart';
import 'package:cat_diary/features/medication/domain/medication_catalog_repository.dart';
import 'package:drift/drift.dart';

class DriftMedicationCatalogRepository implements MedicationCatalogRepository {
  const DriftMedicationCatalogRepository(this._dao);

  final MedicationCatalogDao _dao;

  @override
  Stream<List<MedicationCatalogItem>> watchAll(int catId) {
    return _dao
        .watchAll(catId)
        .map((rows) => rows.map(_toDomain).toList(growable: false));
  }

  @override
  Future<MedicationCatalogItem?> getById(int id) async {
    final row = await _dao.getById(id);
    return row == null ? null : _toDomain(row);
  }

  @override
  Future<int> create(int catId, MedicationCatalogDraft draft) {
    _validate(draft);
    return _dao.insert(
      MedicationsCompanion.insert(
        catId: catId,
        name: draft.name.trim(),
        createdAt: DateTime.now().millisecondsSinceEpoch,
        strength: Value<String?>(_nullIfBlank(draft.strength)),
        defaultDose: Value<String?>(_nullIfBlank(draft.defaultDose)),
        route: Value<String?>(_nullIfBlank(draft.route)),
        instructions: Value<String?>(_nullIfBlank(draft.instructions)),
        prescribingVet: Value<String?>(_nullIfBlank(draft.prescribingVet)),
      ),
    );
  }

  @override
  Future<void> update(int id, MedicationCatalogDraft draft) async {
    _validate(draft);
    final affected = await _dao.update(
      id,
      MedicationsCompanion(
        name: Value<String>(draft.name.trim()),
        strength: Value<String?>(_nullIfBlank(draft.strength)),
        defaultDose: Value<String?>(_nullIfBlank(draft.defaultDose)),
        route: Value<String?>(_nullIfBlank(draft.route)),
        instructions: Value<String?>(_nullIfBlank(draft.instructions)),
        prescribingVet: Value<String?>(_nullIfBlank(draft.prescribingVet)),
      ),
    );
    if (affected == 0) {
      throw StateError('药品档案不存在');
    }
  }

  @override
  Future<void> delete(int id) async {
    final affected = await _dao.delete(id);
    if (affected == 0) {
      throw StateError('药品档案不存在');
    }
  }

  void _validate(MedicationCatalogDraft draft) {
    if (draft.name.trim().isEmpty) {
      throw ArgumentError.value(draft.name, 'name', '不能为空');
    }
  }

  MedicationCatalogItem _toDomain(MedicationRow row) {
    return MedicationCatalogItem(
      id: row.id,
      catId: row.catId,
      name: row.name,
      strength: row.strength,
      defaultDose: row.defaultDose,
      route: row.route,
      instructions: row.instructions,
      prescribingVet: row.prescribingVet,
      createdAt: DateTime.fromMillisecondsSinceEpoch(row.createdAt),
    );
  }

  static String? _nullIfBlank(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}
