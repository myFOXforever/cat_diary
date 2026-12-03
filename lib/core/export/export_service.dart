import 'dart:convert';
import 'dart:io';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/database_tables.dart';
import 'package:csv/csv.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class ExportService {
  ExportService(this._database, {Future<Directory> Function()? rootLoader})
    : _rootLoader = rootLoader ?? getApplicationSupportDirectory;

  final AppDatabase _database;
  final Future<Directory> Function() _rootLoader;

  Future<File> exportJson() async {
    final directory = await _exportDirectory('json');
    final file = File(
      p.join(directory.path, 'cat_diary_export_${_timestamp()}.json'),
    );
    final content = <String, Object?>{
      'format': 'cat_diary_export',
      'formatVersion': 1,
      'schemaVersion': _database.schemaVersion,
      'exportedAt': DateTime.now().toUtc().toIso8601String(),
      'tables': await _readTables(),
    };
    await file.writeAsString(
      const JsonEncoder.withIndent('  ').convert(content),
      flush: true,
    );
    return file;
  }

  Future<List<File>> exportCsv() async {
    final exportDirectory = await _exportDirectory('csv');
    final directory = await Directory(
      p.join(exportDirectory.path, 'cat_diary_csv_${_timestamp()}'),
    ).create(recursive: true);
    final files = <File>[];

    for (final table in DatabaseTables.all) {
      final columns = await _columnsFor(table);
      final rows = await _database.customSelect('SELECT * FROM "$table"').get();
      final csvRows = <List<Object?>>[
        columns,
        for (final row in rows)
          <Object?>[for (final column in columns) row.data[column]],
      ];
      final file = File(p.join(directory.path, '$table.csv'));
      await file.writeAsString(Csv(addBom: true).encode(csvRows), flush: true);
      files.add(file);
    }
    return files;
  }

  Future<Map<String, List<Map<String, Object?>>>> _readTables() async {
    final result = <String, List<Map<String, Object?>>>{};
    for (final table in DatabaseTables.all) {
      final rows = await _database.customSelect('SELECT * FROM "$table"').get();
      result[table] = <Map<String, Object?>>[
        for (final row in rows) Map<String, Object?>.of(row.data),
      ];
    }
    return result;
  }

  Future<List<String>> _columnsFor(String table) async {
    final rows = await _database
        .customSelect('PRAGMA table_info("$table")')
        .get();
    return <String>[for (final row in rows) row.read<String>('name')];
  }

  Future<Directory> _exportDirectory(String kind) async {
    final root = await _rootLoader();
    return Directory(
      p.join(root.path, 'exports', kind),
    ).create(recursive: true);
  }

  static String _timestamp() {
    final now = DateTime.now();
    return '${now.year}'
        '${now.month.toString().padLeft(2, '0')}'
        '${now.day.toString().padLeft(2, '0')}_'
        '${now.hour.toString().padLeft(2, '0')}'
        '${now.minute.toString().padLeft(2, '0')}'
        '${now.second.toString().padLeft(2, '0')}';
  }
}
