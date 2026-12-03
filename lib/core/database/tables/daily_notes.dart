import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('DailyNoteRow')
class DailyNotes extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  /// 本地日期 YYYY-MM-DD。
  TextColumn get localDate => text()();

  TextColumn get generalNote => text().nullable()();

  IntColumn get createdAt => integer()();

  IntColumn get updatedAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    'UNIQUE (cat_id, local_date)',
  ];
}
