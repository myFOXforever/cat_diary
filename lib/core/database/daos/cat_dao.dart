import 'package:cat_diary/core/database/app_database.dart';
import 'package:drift/drift.dart';

/// 猫咪档案的数据访问层，只负责查询与写入，不包含业务默认值。
class CatDao {
  const CatDao(this._db);

  final AppDatabase _db;

  Stream<CatRow?> watchPrimaryCat() {
    return (_db.select(_db.cats)
          ..where((table) => table.isArchived.equals(false))
          ..orderBy(<OrderingTerm Function($CatsTable)>[
            (table) => OrderingTerm.asc(table.createdAt),
          ])
          ..limit(1))
        .watchSingleOrNull();
  }

  Stream<List<CatRow>> watchActiveCats() {
    return (_db.select(_db.cats)
          ..where((table) => table.isArchived.equals(false))
          ..orderBy(<OrderingTerm Function($CatsTable)>[
            (table) => OrderingTerm.asc(table.createdAt),
          ]))
        .watch();
  }

  Future<CatRow?> getPrimaryCat() {
    return (_db.select(_db.cats)
          ..where((table) => table.isArchived.equals(false))
          ..orderBy(<OrderingTerm Function($CatsTable)>[
            (table) => OrderingTerm.asc(table.createdAt),
          ])
          ..limit(1))
        .getSingleOrNull();
  }

  Future<CatRow?> getCatById(int id) {
    return (_db.select(
      _db.cats,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<int> insertCat(CatsCompanion companion) {
    return _db.into(_db.cats).insert(companion);
  }

  Future<int> updateCat(int id, CatsCompanion companion) {
    return (_db.update(
      _db.cats,
    )..where((table) => table.id.equals(id))).write(companion);
  }

  Future<int> archiveCat(int id, {required int updatedAt}) {
    return (_db.update(_db.cats)..where((table) => table.id.equals(id))).write(
      CatsCompanion(
        isArchived: const Value<bool>(true),
        updatedAt: Value<int>(updatedAt),
      ),
    );
  }
}
