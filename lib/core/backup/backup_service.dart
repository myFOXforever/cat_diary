import 'dart:convert';
import 'dart:io';

import 'package:archive/archive_io.dart';
import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/database_tables.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:path/path.dart' as p;

class BackupException implements Exception {
  const BackupException(this.message);

  final String message;

  @override
  String toString() => message;
}

class BackupRestoreSummary {
  const BackupRestoreSummary({required this.mediaFiles});

  final int mediaFiles;
}

class BackupService {
  BackupService(this._database, this._storage);

  final AppDatabase _database;
  final MediaStorage _storage;

  Future<File> createBackup() async {
    final root = await _storage.root;
    final databasePath = await _databaseFilePath();
    if (databasePath == null || databasePath.isEmpty) {
      throw const BackupException('当前数据库不是文件数据库，无法备份');
    }

    final timestamp = _timestamp();
    final backupDirectory = Directory(p.join(root.path, 'backups'));
    await backupDirectory.create(recursive: true);
    final tempDirectory = Directory(
      p.join(backupDirectory.path, '.tmp_$timestamp'),
    );
    await tempDirectory.create(recursive: true);

    try {
      final databaseCopy = File(p.join(tempDirectory.path, 'database.sqlite'));
      await _database.customStatement(
        "VACUUM INTO '${_escapeSqlPath(databaseCopy.path)}'",
      );

      final manifest = File(p.join(tempDirectory.path, 'manifest.json'));
      await manifest.writeAsString(
        const JsonEncoder.withIndent('  ').convert(<String, Object?>{
          'format': 'cat_diary_backup',
          'formatVersion': 1,
          'schemaVersion': _database.schemaVersion,
          'createdAt': DateTime.now().toUtc().toIso8601String(),
          'tables': DatabaseTables.all,
        }),
        flush: true,
      );

      final zipFile = File(
        p.join(backupDirectory.path, 'cat_diary_backup_$timestamp.zip'),
      );
      final encoder = ZipFileEncoder();
      encoder.create(zipFile.path);
      try {
        await encoder.addFile(manifest, 'manifest.json');
        await encoder.addFile(File(databasePath), 'database.sqlite');

        final mediaDirectory = Directory(p.join(root.path, 'media'));
        if (await mediaDirectory.exists()) {
          await for (final entity in mediaDirectory.list(
            recursive: true,
            followLinks: false,
          )) {
            if (entity is File) {
              final relativePath = p
                  .relative(entity.path, from: root.path)
                  .replaceAll('\\', '/');
              await encoder.addFile(entity, relativePath);
            }
          }
        }
      } finally {
        await encoder.close();
      }
      return zipFile;
    } finally {
      if (await tempDirectory.exists()) {
        await tempDirectory.delete(recursive: true);
      }
    }
  }

  Future<BackupRestoreSummary> restore(File zipFile) async {
    if (!await zipFile.exists()) {
      throw const BackupException('备份文件不存在');
    }

    final Archive archive;
    try {
      archive = ZipDecoder().decodeBytes(await zipFile.readAsBytes());
    } on Object {
      throw const BackupException('备份文件损坏或不是有效的 ZIP');
    }

    final manifestFile = archive.findFile('manifest.json');
    final databaseFile = archive.findFile('database.sqlite');
    if (manifestFile == null || databaseFile == null) {
      throw const BackupException('备份缺少 manifest 或数据库文件');
    }

    final Map<String, dynamic> manifest;
    try {
      manifest =
          jsonDecode(utf8.decode(manifestFile.content)) as Map<String, dynamic>;
    } on Object {
      throw const BackupException('备份 manifest 格式不正确');
    }
    if (manifest['format'] != 'cat_diary_backup' ||
        manifest['formatVersion'] != 1) {
      throw const BackupException('不支持的备份格式');
    }
    final backupSchemaVersion = manifest['schemaVersion'];
    if (backupSchemaVersion != _database.schemaVersion) {
      throw BackupException(
        '备份 schema 版本为 $backupSchemaVersion，'
        '当前为 ${_database.schemaVersion}，无法直接恢复',
      );
    }

    final root = await _storage.root;
    final timestamp = _timestamp();
    final tempDirectory = Directory(
      p.join(root.path, 'backups', '.restore_$timestamp'),
    );
    await tempDirectory.create(recursive: true);

    try {
      final restoredDatabase = File(
        p.join(tempDirectory.path, 'backup.sqlite'),
      );
      await restoredDatabase.writeAsBytes(databaseFile.content, flush: true);

      var mediaFiles = 0;
      final mediaRoot = Directory(p.join(root.path, 'media'));
      await mediaRoot.create(recursive: true);
      for (final file in archive.files) {
        if (!file.isFile) {
          continue;
        }
        final name = file.name.replaceAll('\\', '/');
        if (!name.startsWith('media/') || name.contains('..')) {
          continue;
        }
        final relative = name.substring('media/'.length);
        if (relative.isEmpty) {
          continue;
        }
        final target = File(
          p.joinAll(<String>[mediaRoot.path, ...relative.split('/')]),
        );
        if (!p.isWithin(mediaRoot.path, target.path)) {
          throw const BackupException('备份包含非法媒体路径');
        }
        await target.parent.create(recursive: true);
        await target.writeAsBytes(file.content, flush: true);
        mediaFiles++;
      }

      await _replaceDatabase(restoredDatabase);
      return BackupRestoreSummary(mediaFiles: mediaFiles);
    } finally {
      if (await tempDirectory.exists()) {
        await tempDirectory.delete(recursive: true);
      }
    }
  }

  Future<void> _replaceDatabase(File backupDatabase) async {
    final escaped = _escapeSqlPath(backupDatabase.path);
    await _database.customStatement('PRAGMA foreign_keys = OFF');
    try {
      await _database.customStatement(
        "ATTACH DATABASE '$escaped' AS restore_db",
      );
      try {
        final backupTables = await _database
            .customSelect(
              "SELECT name FROM restore_db.sqlite_master WHERE type = 'table'",
            )
            .get();
        final names = <String>{
          for (final row in backupTables) row.read<String>('name'),
        };
        final missing = DatabaseTables.all.where(
          (table) => !names.contains(table),
        );
        if (missing.isNotEmpty) {
          throw BackupException('备份缺少数据表：${missing.join(', ')}');
        }

        await _database.transaction(() async {
          for (final table in DatabaseTables.all) {
            await _database.customStatement('DELETE FROM "$table"');
          }
          for (final table in DatabaseTables.all) {
            await _database.customStatement(
              'INSERT INTO "$table" SELECT * FROM restore_db."$table"',
            );
          }
          final violations = await _database
              .customSelect('PRAGMA foreign_key_check')
              .get();
          if (violations.isNotEmpty) {
            throw const BackupException('恢复后数据完整性校验失败');
          }
        });
      } finally {
        await _database.customStatement('DETACH DATABASE restore_db');
      }
    } on BackupException {
      rethrow;
    } on Object {
      throw const BackupException('写入恢复数据失败，已保留原有数据');
    } finally {
      await _database.customStatement('PRAGMA foreign_keys = ON');
    }
  }

  Future<String?> _databaseFilePath() async {
    final rows = await _database.customSelect('PRAGMA database_list').get();
    for (final row in rows) {
      if (row.read<String>('name') == 'main') {
        final path = row.readNullable<String>('file');
        return path == null || path.isEmpty ? null : path;
      }
    }
    return null;
  }

  static String _escapeSqlPath(String path) => path.replaceAll("'", "''");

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
