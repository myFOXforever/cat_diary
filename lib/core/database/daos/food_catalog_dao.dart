import 'package:cat_diary/core/database/app_database.dart';
import 'package:drift/drift.dart';

class FoodCatalogDao {
  const FoodCatalogDao(this._db);

  final AppDatabase _db;

  Stream<List<FoodCatalogRow>> watchAll(int catId) {
    return (_db.select(_db.foodCatalog)
          ..where((table) => table.catId.equals(catId))
          ..orderBy(<OrderingTerm Function($FoodCatalogTable)>[
            (table) => OrderingTerm.asc(table.name),
            (table) => OrderingTerm.asc(table.id),
          ]))
        .watch();
  }

  Future<FoodCatalogRow?> getById(int id) {
    return (_db.select(
      _db.foodCatalog,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<int> insert(FoodCatalogCompanion companion) {
    return _db.into(_db.foodCatalog).insert(companion);
  }

  Future<int> update(int id, FoodCatalogCompanion companion) {
    return (_db.update(
      _db.foodCatalog,
    )..where((table) => table.id.equals(id))).write(companion);
  }

  Future<int> delete(int id) {
    return (_db.delete(
      _db.foodCatalog,
    )..where((table) => table.id.equals(id))).go();
  }
}
