import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('ReminderRow')
class Reminders extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  TextColumn get reminderType => text()();

  TextColumn get title => text()();

  TextColumn get detail => text().nullable()();

  IntColumn get hour => integer()();

  IntColumn get minute => integer()();

  /// 位掩码，默认 127（星期一到星期日全选）。
  IntColumn get weekdaysMask => integer().withDefault(const Constant(127))();

  BoolColumn get enabled => boolean().withDefault(const Constant(true))();

  IntColumn get createdAt => integer()();
}
