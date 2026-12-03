import 'dart:io';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/media_dao.dart';
import 'package:cat_diary/core/media/drift_media_repository.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  late AppDatabase database;
  late DriftMediaRepository repository;
  late MediaStorage storage;
  late Directory root;
  late Directory sourceDirectory;
  late int catId;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    root = await Directory.systemTemp.createTemp('cat_diary_media_root_');
    sourceDirectory = await Directory.systemTemp.createTemp(
      'cat_diary_media_source_',
    );
    storage = MediaStorage(rootLoader: () async => root);
    repository = DriftMediaRepository(MediaDao(database), storage);
  });

  tearDown(() async {
    await database.close();
    await root.delete(recursive: true);
    await sourceDirectory.delete(recursive: true);
  });

  Future<StoredMedia> storeSample(String name) async {
    final file = File(p.join(sourceDirectory.path, name));
    await file.writeAsBytes(<int>[9, 8, 7]);
    return storage.storeFile(file);
  }

  test('附件写入、读取与单张删除会同步清理文件', () async {
    final stored = await storeSample('one.jpg');
    final attachment = await repository.add(
      catId: catId,
      ownerType: MediaOwnerType.litter,
      ownerId: 42,
      media: stored,
    );

    final attachments = await repository.getForOwner(
      ownerType: MediaOwnerType.litter,
      ownerId: 42,
    );
    expect(attachments, hasLength(1));
    expect(attachments.single.relativePath, stored.relativePath);
    final file = await repository.resolveFile(attachments.single);
    expect(await file.exists(), isTrue);

    await repository.delete(attachment.id);
    expect(
      await repository.getForOwner(
        ownerType: MediaOwnerType.litter,
        ownerId: 42,
      ),
      isEmpty,
    );
    expect(await file.exists(), isFalse);
  });

  test('按记录批量删除附件并清理多张图片', () async {
    final first = await storeSample('two-a.png');
    final second = await storeSample('two-b.jpg');
    await repository.add(
      catId: catId,
      ownerType: MediaOwnerType.mood,
      ownerId: 7,
      media: first,
    );
    await repository.add(
      catId: catId,
      ownerType: MediaOwnerType.mood,
      ownerId: 7,
      media: second,
    );

    final files = <File>[
      await storage.resolveFile(first.relativePath),
      await storage.resolveFile(second.relativePath),
    ];
    expect(await files[0].exists(), isTrue);
    expect(await files[1].exists(), isTrue);

    await repository.deleteForOwner(ownerType: MediaOwnerType.mood, ownerId: 7);

    expect(
      await repository.getForOwner(ownerType: MediaOwnerType.mood, ownerId: 7),
      isEmpty,
    );
    expect(await files[0].exists(), isFalse);
    expect(await files[1].exists(), isFalse);
  });

  test('附件文件已缺失时删除仍能完成数据库清理', () async {
    final stored = await storeSample('missing.jpg');
    final attachment = await repository.add(
      catId: catId,
      ownerType: MediaOwnerType.weight,
      ownerId: 9,
      media: stored,
    );
    final file = await storage.resolveFile(stored.relativePath);
    await file.delete();

    await repository.delete(attachment.id);

    expect(
      await repository.getForOwner(
        ownerType: MediaOwnerType.weight,
        ownerId: 9,
      ),
      isEmpty,
    );
  });
}
