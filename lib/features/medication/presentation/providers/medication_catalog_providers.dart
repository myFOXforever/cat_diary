import 'package:cat_diary/core/database/daos/medication_catalog_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/medication/data/drift_medication_catalog_repository.dart';
import 'package:cat_diary/features/medication/domain/medication_catalog_item.dart';
import 'package:cat_diary/features/medication/domain/medication_catalog_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final medicationCatalogRepositoryProvider =
    Provider<MedicationCatalogRepository>((ref) {
      return DriftMedicationCatalogRepository(
        MedicationCatalogDao(ref.watch(appDatabaseProvider)),
      );
    });

final medicationCatalogItemsProvider =
    StreamProvider<List<MedicationCatalogItem>>((ref) {
      final catId = ref.watch(primaryCatProvider).value?.id;
      if (catId == null) {
        return Stream<List<MedicationCatalogItem>>.value(
          const <MedicationCatalogItem>[],
        );
      }
      return ref.watch(medicationCatalogRepositoryProvider).watchAll(catId);
    });
