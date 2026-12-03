import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:drift/drift.dart';

class WeightDao {
  const WeightDao(this._db);

  final AppDatabase _db;

  Stream<List<WeightRecordRow>> watchForDay(int catId, DateTime day) {
    final startMs = AppDates.startOfDayMs(day);
    final endMs = AppDates.endOfDayExclusiveMs(day);
    return (_db.select(_db.weightRecords)
          ..where(
            (table) =>
                table.catId.equals(catId) &
                table.recordedAt.isBiggerOrEqualValue(startMs) &
                table.recordedAt.isSmallerThanValue(endMs),
          )
          ..orderBy(<OrderingTerm Function($WeightRecordsTable)>[
            (table) => OrderingTerm.desc(table.recordedAt),
            (table) => OrderingTerm.desc(table.id),
          ]))
        .watch();
  }

  Stream<WeightRecordRow?> watchLatestUpTo(int catId, DateTime day) {
    final endMs = AppDates.endOfDayExclusiveMs(day);
    return (_db.select(_db.weightRecords)
          ..where(
            (table) =>
                table.catId.equals(catId) &
                table.recordedAt.isSmallerThanValue(endMs),
          )
          ..orderBy(<OrderingTerm Function($WeightRecordsTable)>[
            (table) => OrderingTerm.desc(table.recordedAt),
            (table) => OrderingTerm.desc(table.id),
          ])
          ..limit(1))
        .watchSingleOrNull();
  }

  Stream<List<WeightRecordRow>> watchInRange(int catId, DayRange range) {
    return (_db.select(_db.weightRecords)
          ..where(
            (table) =>
                table.catId.equals(catId) &
                table.recordedAt.isBiggerOrEqualValue(range.startMs) &
                table.recordedAt.isSmallerThanValue(range.endExclusiveMs),
          )
          ..orderBy(<OrderingTerm Function($WeightRecordsTable)>[
            (table) => OrderingTerm.desc(table.recordedAt),
            (table) => OrderingTerm.desc(table.id),
          ]))
        .watch();
  }

  Future<WeightRecordRow?> getById(int id) {
    return (_db.select(
      _db.weightRecords,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<int> insert(WeightRecordsCompanion companion) {
    return _db.into(_db.weightRecords).insert(companion);
  }

  Future<int> update(int id, WeightRecordsCompanion companion) {
    return (_db.update(
      _db.weightRecords,
    )..where((table) => table.id.equals(id))).write(companion);
  }

  Future<int> delete(int id) {
    return (_db.delete(
      _db.weightRecords,
    )..where((table) => table.id.equals(id))).go();
  }
}
