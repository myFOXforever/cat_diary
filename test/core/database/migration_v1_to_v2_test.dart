import 'dart:io';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

void main() {
  test('v1 数据库升级到 v2 会保留数据并创建病历/照片表', () async {
    final directory = await Directory.systemTemp.createTemp(
      'cat_diary_migration_',
    );
    final file = File(p.join(directory.path, 'v1.sqlite'));
    addTearDown(() async {
      await directory.delete(recursive: true);
    });

    final raw = sqlite3.open(file.path);
    raw.execute('PRAGMA user_version = 1');
    raw.execute('''
      CREATE TABLE cats (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        avatar_path TEXT,
        birthday TEXT,
        gender TEXT,
        breed TEXT,
        neutered INTEGER,
        memo TEXT,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        is_archived INTEGER NOT NULL DEFAULT 0
      )
    ''');
    raw.execute(
      'INSERT INTO cats (name, created_at, updated_at, is_archived) '
      'VALUES (?, ?, ?, 0)',
      <Object?>['旧数据猫咪', 1, 1],
    );
    raw.close();

    final database = AppDatabase.forTesting(NativeDatabase(file));
    addTearDown(database.close);

    final tables = await database
        .customSelect("SELECT name FROM sqlite_master WHERE type = 'table'")
        .get();
    final tableNames = <String>{
      for (final row in tables) row.read<String>('name'),
    };
    expect(
      tableNames,
      containsAll(<String>['medical_records', 'photo_records']),
    );
    expect(tableNames, contains('cats'));

    final cats = await database.customSelect('SELECT name FROM cats').get();
    expect(cats, hasLength(1));
    expect(cats.single.read<String>('name'), '旧数据猫咪');

    final version = await database
        .customSelect('PRAGMA user_version')
        .getSingle();
    expect(version.read<int>('user_version'), 2);
    expect(database.schemaVersion, 2);

    final indexes = await database.customSelect(
      '''SELECT name FROM sqlite_master
          WHERE type = 'index' AND name IN
          ('idx_medical_cat_time', 'idx_photo_cat_time')''',
    ).get();
    expect(indexes, hasLength(2));
  });
}
