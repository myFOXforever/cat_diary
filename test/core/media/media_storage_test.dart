import 'dart:io';

import 'package:cat_diary/core/media/media_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:path/path.dart' as p;

void main() {
  test('图片复制到私有目录并返回相对路径', () async {
    final root = await Directory.systemTemp.createTemp('cat_diary_media_');
    final sourceDirectory = await Directory.systemTemp.createTemp(
      'cat_diary_source_',
    );
    addTearDown(() async {
      await root.delete(recursive: true);
      await sourceDirectory.delete(recursive: true);
    });

    final source = File(p.join(sourceDirectory.path, 'photo.jpg'));
    await source.writeAsBytes(<int>[1, 2, 3, 4]);

    final storage = MediaStorage(rootLoader: () async => root);
    final stored = await storage.storeFile(source);

    expect(stored.relativePath, startsWith('media/'));
    expect(stored.relativePath, endsWith('.jpg'));
    expect(stored.mimeType, 'image/jpeg');
    expect(stored.fileSizeBytes, 4);
    expect(stored.relativePath, isNot(contains('\\')));

    final storedFile = await storage.resolveFile(stored.relativePath);
    expect(await storedFile.exists(), isTrue);
    expect(await storedFile.readAsBytes(), <int>[1, 2, 3, 4]);

    await storage.deleteRelative(stored.relativePath);
    expect(await storedFile.exists(), isFalse);
  });
}
