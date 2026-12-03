import 'dart:io';

import 'package:archive/archive.dart';
import 'package:cat_diary/core/backup/backup_service.dart';
import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/media_dao.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/core/media/drift_media_repository.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/weight/data/drift_weight_repository.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('ZIP 备份包含数据库与图片，并可完整恢复', () async {
    final root = await Directory.systemTemp.createTemp('cat_diary_backup_');
    final sourceDirectory = await Directory.systemTemp.createTemp(
      'cat_diary_backup_src_',
    );
    final databaseFile = File(p.join(root.path, 'cat_diary.sqlite'));
    final database = AppDatabase.forTesting(NativeDatabase(databaseFile));
    final storage = MediaStorage(rootLoader: () async => root);
    final backupService = BackupService(database, storage);

    addTearDown(() async {
      await database.close();
      await root.delete(recursive: true);
      await sourceDirectory.delete(recursive: true);
    });

    final catId = (await DriftCatRepository(
      CatDao(database),
    ).ensureDefaultCat()).id;
    final weightRepository = DriftWeightRepository(WeightDao(database));
    final weightId = await weightRepository.create(
      catId,
      WeightDraft(
        weightKg: 4.2,
        recordedAt: DateTime(2026, 12, 3, 9),
        note: '备份测试',
      ),
    );

    final sourceImage = File(p.join(sourceDirectory.path, 'photo.jpg'));
    await sourceImage.writeAsBytes(<int>[1, 2, 3, 4]);
    final stored = await storage.storeFile(sourceImage);
    final mediaRepository = DriftMediaRepository(MediaDao(database), storage);
    await mediaRepository.add(
      catId: catId,
      ownerType: MediaOwnerType.weight,
      ownerId: weightId,
      media: stored,
    );

    final backup = await backupService.createBackup();
    expect(await backup.exists(), isTrue);
    expect(await backup.length(), greaterThan(0));

    final archive = ZipDecoder().decodeBytes(await backup.readAsBytes());
    expect(archive.findFile('manifest.json'), isNotNull);
    expect(archive.findFile('database.sqlite'), isNotNull);
    expect(
      archive.findFile('media/${stored.relativePath.substring(6)}'),
      isNotNull,
    );

    // 破坏当前数据，再从备份恢复。
    await database.delete(database.weightRecords).go();
    await database.delete(database.mediaAttachments).go();
    await (database.update(database.cats)
          ..where((table) => table.id.equals(catId)))
        .write(const CatsCompanion(name: Value<String>('被修改')));
    await storage.deleteRelative(stored.relativePath);
    expect(
      await (await storage.resolveFile(stored.relativePath)).exists(),
      isFalse,
    );

    final result = await backupService.restore(backup);
    expect(result.mediaFiles, 1);

    final cat = await DriftCatRepository(CatDao(database)).getPrimaryCat();
    expect(cat!.name, '小橘');
    final weights = await database.select(database.weightRecords).get();
    expect(weights, hasLength(1));
    expect(weights.single.note, '备份测试');
    final attachments = await database.select(database.mediaAttachments).get();
    expect(attachments, hasLength(1));
    final restoredImage = await storage.resolveFile(stored.relativePath);
    expect(await restoredImage.exists(), isTrue);
    expect(await restoredImage.readAsBytes(), <int>[1, 2, 3, 4]);
  });

  test('备份输出路径不可写时向上抛出错误', () async {
    final root = await Directory.systemTemp.createTemp(
      'cat_diary_backup_fail_',
    );
    final database = AppDatabase.forTesting(
      NativeDatabase(File(p.join(root.path, 'db.sqlite'))),
    );
    final blocker = File(p.join(root.path, 'blocked'));
    await blocker.writeAsString('not a directory');
    final storage = MediaStorage(
      rootLoader: () async => Directory(p.join(blocker.path, 'nested')),
    );
    addTearDown(() async {
      await database.close();
      await root.delete(recursive: true);
    });
    await DriftCatRepository(CatDao(database)).ensureDefaultCat();

    final service = BackupService(database, storage);
    await expectLater(service.createBackup(), throwsA(anything));
  });
}
