import 'dart:io';

import 'package:cat_diary/core/media/image_service.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/media/media_repository.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

/// 表单里的图片草稿：已有附件、待添加的临时图片和待删除附件。
class MediaAttachmentManager extends ChangeNotifier {
  MediaAttachmentManager({
    required MediaRepository repository,
    required ImageService imageService,
    required MediaStorage storage,
    required this.ownerType,
    this.ownerId,
  }) : _repository = repository,
       _imageService = imageService,
       _storage = storage;

  final MediaRepository _repository;
  final ImageService _imageService;
  final MediaStorage _storage;
  final MediaOwnerType ownerType;
  final int? ownerId;

  final List<MediaAttachment> _existing = <MediaAttachment>[];
  final Map<int, File> _existingFiles = <int, File>{};
  final List<XFile> _pending = <XFile>[];
  final Set<int> _removedIds = <int>{};

  bool _loading = false;
  bool _disposed = false;

  bool get loading => _loading;

  List<MediaAttachment> get visibleExisting => _existing
      .where((attachment) => !_removedIds.contains(attachment.id))
      .toList(growable: false);

  List<XFile> get pending => List<XFile>.unmodifiable(_pending);

  int get totalCount => visibleExisting.length + _pending.length;

  File? fileForExisting(int id) => _existingFiles[id];

  File fileForPending(XFile file) => File(file.path);

  Future<void> load() async {
    final id = ownerId;
    if (id == null) {
      return;
    }
    _loading = true;
    _notify();
    try {
      final attachments = await _repository.getForOwner(
        ownerType: ownerType,
        ownerId: id,
      );
      for (final attachment in attachments) {
        _existingFiles[attachment.id] = await _repository.resolveFile(
          attachment,
        );
      }
      _existing
        ..clear()
        ..addAll(attachments);
    } on Object {
      // 附件读取失败不应阻止记录本身编辑；表单可继续保存。
    } finally {
      _loading = false;
      _notify();
    }
  }

  Future<void> addImages() async {
    final files = await _imageService.pickCompressedImages();
    if (files.isEmpty || _disposed) {
      return;
    }
    _pending.addAll(
      files.take(9 - totalCount).where((file) => file.path.isNotEmpty),
    );
    _notify();
  }

  void removeExisting(int id) {
    _removedIds.add(id);
    _notify();
  }

  void removePendingAt(int index) {
    if (index < 0 || index >= _pending.length) {
      return;
    }
    _pending.removeAt(index);
    _notify();
  }

  /// 应用草稿：删除被移除的附件，把新图片复制到私有目录并写入附件表。
  Future<void> apply({required int catId, required int recordId}) async {
    for (final id in _removedIds) {
      await _repository.delete(id);
      _existing.removeWhere((attachment) => attachment.id == id);
      _existingFiles.remove(id);
    }
    for (final image in _pending) {
      final stored = await _storage.storeFile(
        File(image.path),
        mimeType: image.mimeType,
      );
      try {
        await _repository.add(
          catId: catId,
          ownerType: ownerType,
          ownerId: recordId,
          media: stored,
        );
      } on Object {
        await _storage.deleteRelative(stored.relativePath);
        rethrow;
      }
    }
    _removedIds.clear();
    _pending.clear();
    _notify();
  }

  Future<void> deleteAll(int recordId) {
    return _repository.deleteForOwner(ownerType: ownerType, ownerId: recordId);
  }

  void _notify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
