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

/// 当前展示的猫咪。第一版固定取最早创建、未归档的一只。
final primaryCatProvider = StreamProvider<Cat?>((ref) {
  return ref.watch(catRepositoryProvider).watchPrimaryCat();
});

final activeCatsProvider = StreamProvider<List<Cat>>((ref) {
  return ref.watch(catRepositoryProvider).watchActiveCats();
});
