import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('MoodRecordRow')
@TableIndex(name: 'idx_mood_cat_time', columns: {#catId, #recordedAt})
class MoodRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  /// 1..5；未知时保持 null。
  IntColumn get moodLevel => integer().nullable()();

  TextColumn get appetiteLevel => text().nullable()();

  TextColumn get activityLevel => text().nullable()();

  TextColumn get symptomsJson => text().nullable()();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    'CHECK (mood_level IS NULL OR mood_level BETWEEN 1 AND 5)',
  ];
}
