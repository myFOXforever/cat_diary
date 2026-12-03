import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:drift/native.dart';

Future<AppDatabase> createTestDatabase() async {
  final database = AppDatabase.forTesting(NativeDatabase.memory());
  await DriftCatRepository(CatDao(database)).ensureDefaultCat();
  return database;
}
