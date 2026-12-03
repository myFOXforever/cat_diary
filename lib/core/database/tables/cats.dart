import 'package:drift/drift.dart';

@DataClassName('CatRow')
class Cats extends Table {
  IntColumn get id => integer().autoIncrement()();

  TextColumn get name => text()();

  TextColumn get avatarPath => text().nullable()();

  /// YYYY-MM-DD；未知时保持 null。
  TextColumn get birthday => text().nullable()();

  TextColumn get gender => text().nullable()();

  TextColumn get breed => text().nullable()();

  BoolColumn get neutered => boolean().nullable()();

  TextColumn get memo => text().nullable()();

  IntColumn get createdAt => integer()();

  IntColumn get updatedAt => integer()();

  BoolColumn get isArchived => boolean().withDefault(const Constant(false))();
}
