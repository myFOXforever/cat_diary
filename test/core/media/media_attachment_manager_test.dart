import 'dart:io';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/media_dao.dart';
import 'package:cat_diary/core/media/drift_media_repository.dart';
import 'package:cat_diary/core/media/image_service.dart';
import 'package:cat_diary/core/media/media_attachment_manager.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as p;

class _FakeImageService extends ImageService {
  _FakeImageService(this.files);

  final List<XFile> files;

  @override
  Future<List<XFile>> pickCompressedImages() async => files;
}

void main() {
  test('图片草稿应用后复制到私有目录并写入附件表', () async {
    final database = AppDatabase.forTesting(NativeDatabase.memory());
    final catId = (await DriftCatRepository(
      CatDao(database),
    ).ensureDefaultCat()).id;
    final root = await Directory.systemTemp.createTemp(
      'cat_diary_manager_root_',
    );
    final sourceDirectory = await Directory.systemTemp.createTemp(
      'cat_diary_manager_source_',
    );
    addTearDown(() async {
      await database.close();
      await root.delete(recursive: true);
      await sourceDirectory.delete(recursive: true);
    });

    final source = File(p.join(sourceDirectory.path, 'picked.jpg'));
    await source.writeAsBytes(<int>[4, 5, 6]);
    final storage = MediaStorage(rootLoader: () async => root);
    final repository = DriftMediaRepository(MediaDao(database), storage);

    final manager = MediaAttachmentManager(
      repository: repository,
      imageService: _FakeImageService(<XFile>[XFile(source.path)]),
      storage: storage,
      ownerType: MediaOwnerType.medication,
    );
    addTearDown(manager.dispose);

    await manager.addImages();
    expect(manager.pending, hasLength(1));

    await manager.apply(catId: catId, recordId: 1);
    final attachments = await repository.getForOwner(
      ownerType: MediaOwnerType.medication,
      ownerId: 1,
    );
    expect(attachments, hasLength(1));
    final storedFile = await repository.resolveFile(attachments.single);
    expect(await storedFile.exists(), isTrue);

    final editManager = MediaAttachmentManager(
      repository: repository,
      imageService: _FakeImageService(const <XFile>[]),
      storage: storage,
      ownerType: MediaOwnerType.medication,
      ownerId: 1,
    );
    addTearDown(editManager.dispose);
    await editManager.load();
    expect(editManager.visibleExisting, hasLength(1));

    editManager.removeExisting(attachments.single.id);
    await editManager.apply(catId: catId, recordId: 1);

    expect(editManager.visibleExisting, isEmpty);
    expect(await storedFile.exists(), isFalse);
    expect(
      await repository.getForOwner(
        ownerType: MediaOwnerType.medication,
        ownerId: 1,
      ),
      isEmpty,
    );
  });
}
