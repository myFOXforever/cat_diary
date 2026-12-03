import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('FoodCatalogRow')
class FoodCatalog extends Table {
  @override
  String get tableName => 'food_catalog';

  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  TextColumn get foodType => text()();

  TextColumn get brand => text().nullable()();

  TextColumn get name => text()();

  TextColumn get flavor => text().nullable()();

  RealColumn get packageSizeG => real().nullable()();

  TextColumn get memo => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    '''CHECK (food_type IN ('DRY_FOOD', 'TREAT', 'CAN', 'POUCH', 'FREEZE_DRIED', 'OTHER'))''',
  ];
}
