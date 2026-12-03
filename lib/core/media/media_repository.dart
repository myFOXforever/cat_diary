import 'dart:io';

import 'package:cat_diary/core/media/media_models.dart';

abstract interface class MediaRepository {
  Future<List<MediaAttachment>> getForOwner({
    required MediaOwnerType ownerType,
    required int ownerId,
  });

  Future<MediaAttachment> add({
    required int catId,
    required MediaOwnerType ownerType,
    required int ownerId,
    required StoredMedia media,
    String? caption,
  });

  Future<void> delete(int id);

  Future<void> deleteForOwner({
    required MediaOwnerType ownerType,
    required int ownerId,
  });

  Future<File> resolveFile(MediaAttachment attachment);
}
