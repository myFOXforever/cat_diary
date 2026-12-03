import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/cats/domain/cat.dart';
import 'package:cat_diary/features/cats/domain/cat_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final catRepositoryProvider = Provider<CatRepository>((ref) {
  final database = ref.watch(appDatabaseProvider);
  return DriftCatRepository(CatDao(database));
});

final selectedCatIdProvider = NotifierProvider<SelectedCatController, int?>(
  SelectedCatController.new,
);

class SelectedCatController extends Notifier<int?> {
  @override
  int? build() => null;

  void select(int? catId) => state = catId;
}

final activeCatsProvider = StreamProvider<List<Cat>>((ref) {
  return ref.watch(catRepositoryProvider).watchActiveCats();
});

/// 当前展示的猫咪。未显式选择时回退到最早创建、未归档的一只。
final primaryCatProvider = Provider<AsyncValue<Cat?>>((ref) {
  final cats = ref.watch(activeCatsProvider);
  final selectedId = ref.watch(selectedCatIdProvider);
  return cats.whenData((list) {
    if (list.isEmpty) {
      return null;
    }
    for (final cat in list) {
      if (cat.id == selectedId) {
        return cat;
      }
    }
    return list.first;
  });
});
