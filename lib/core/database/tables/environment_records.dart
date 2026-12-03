import 'package:cat_diary/core/database/tables/cats.dart';
import 'package:drift/drift.dart';

@DataClassName('EnvironmentRecordRow')
@TableIndex(name: 'idx_environment_cat_time', columns: {#catId, #recordedAt})
class EnvironmentRecords extends Table {
  IntColumn get id => integer().autoIncrement()();

  IntColumn get catId =>
      integer().references(Cats, #id, onDelete: KeyAction.cascade)();

  RealColumn get temperatureC => real().nullable()();

  RealColumn get humidityPct => real().nullable()();

  /// MANUAL / SENSOR / WEATHER / OTHER
  TextColumn get source => text().withDefault(const Constant('MANUAL'))();

  IntColumn get recordedAt => integer()();

  TextColumn get note => text().nullable()();

  IntColumn get createdAt => integer()();

  @override
  List<String> get customConstraints => const <String>[
    'CHECK (humidity_pct IS NULL OR (humidity_pct >= 0 AND humidity_pct <= 100))',
  ];
}
