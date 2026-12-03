import 'dart:io';
import 'dart:math';

import 'package:cat_diary/core/media/media_models.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// 应用私有媒体目录。
///
/// 数据库只存 [StoredMedia.relativePath]；备份时可整体打包 media 目录。
class MediaStorage {
  MediaStorage({Future<Directory> Function()? rootLoader})
    : _rootLoader = rootLoader ?? getApplicationSupportDirectory;

  final Future<Directory> Function() _rootLoader;
  Directory? _cachedRoot;

  Future<Directory> get root async {
    return _cachedRoot ??= await _rootLoader();
  }

  Future<StoredMedia> storeFile(File source, {String? mimeType}) async {
    final rootDirectory = await root;
    final now = DateTime.now();
    final extension = _safeExtension(source.path);
    final mediaDirectory = Directory(
      p.join(
        rootDirectory.path,
        'media',
        now.year.toString().padLeft(4, '0'),
        now.month.toString().padLeft(2, '0'),
      ),
    );
    await mediaDirectory.create(recursive: true);

    final random = Random();
    final fileName =
        '${now.microsecondsSinceEpoch}_${random.nextInt(0xFFFFFF).toRadixString(16)}'
        '$extension';
    final target = File(p.join(mediaDirectory.path, fileName));
    await source.copy(target.path);

    final relativePath = p.posix.join(
      'media',
      now.year.toString().padLeft(4, '0'),
      now.month.toString().padLeft(2, '0'),
      fileName,
    );
    return StoredMedia(
      relativePath: relativePath,
      mimeType: mimeType ?? _mimeTypeForExtension(extension),
      fileSizeBytes: await target.length(),
    );
  }

  Future<File> resolveFile(String relativePath) async {
    final rootDirectory = await root;
    return File(
      p.joinAll(<String>[rootDirectory.path, ...relativePath.split('/')]),
    );
  }

  Future<void> deleteRelative(String relativePath) async {
    try {
      final file = await resolveFile(relativePath);
      if (await file.exists()) {
        await file.delete();
      }
    } on FileSystemException {
      // 删除失败不影响数据库清理；备份恢复流程会做孤儿文件校验。
    }
  }

  static String _safeExtension(String sourcePath) {
    final extension = p.extension(sourcePath).toLowerCase();
    if (<String>[
      '.jpg',
      '.jpeg',
      '.png',
      '.webp',
      '.heic',
    ].contains(extension)) {
      return extension;
    }
    return '.jpg';
  }

  static String _mimeTypeForExtension(String extension) {
    return switch (extension) {
      '.png' => 'image/png',
      '.webp' => 'image/webp',
      '.heic' => 'image/heic',
      _ => 'image/jpeg',
    };
  }
}
