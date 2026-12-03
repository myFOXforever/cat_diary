import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:drift/drift.dart';

class MoodDao {
  const MoodDao(this._db);

  final AppDatabase _db;

  Stream<List<MoodRecordRow>> watchForDay(int catId, DateTime day) {
    final startMs = AppDates.startOfDayMs(day);
    final endMs = AppDates.endOfDayExclusiveMs(day);
    return (_db.select(_db.moodRecords)
          ..where(
            (table) =>
                table.catId.equals(catId) &
                table.recordedAt.isBiggerOrEqualValue(startMs) &
                table.recordedAt.isSmallerThanValue(endMs),
          )
          ..orderBy(<OrderingTerm Function($MoodRecordsTable)>[
            (table) => OrderingTerm.desc(table.recordedAt),
            (table) => OrderingTerm.desc(table.id),
          ]))
        .watch();
  }

  Stream<List<MoodRecordRow>> watchInRange(int catId, DayRange range) {
    return (_db.select(_db.moodRecords)
          ..where(
            (table) =>
                table.catId.equals(catId) &
                table.recordedAt.isBiggerOrEqualValue(range.startMs) &
                table.recordedAt.isSmallerThanValue(range.endExclusiveMs),
          )
          ..orderBy(<OrderingTerm Function($MoodRecordsTable)>[
            (table) => OrderingTerm.desc(table.recordedAt),
            (table) => OrderingTerm.desc(table.id),
          ]))
        .watch();
  }

  Future<MoodRecordRow?> getById(int id) {
    return (_db.select(
      _db.moodRecords,
    )..where((table) => table.id.equals(id))).getSingleOrNull();
  }

  Future<int> insert(MoodRecordsCompanion companion) {
    return _db.into(_db.moodRecords).insert(companion);
  }

  Future<int> update(int id, MoodRecordsCompanion companion) {
    return (_db.update(
      _db.moodRecords,
    )..where((table) => table.id.equals(id))).write(companion);
  }

  Future<int> delete(int id) {
    return (_db.delete(
      _db.moodRecords,
    )..where((table) => table.id.equals(id))).go();
  }
}
