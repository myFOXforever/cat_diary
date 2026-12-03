import 'package:cat_diary/core/database/daos/media_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/core/media/drift_media_repository.dart';
import 'package:cat_diary/core/media/image_service.dart';
import 'package:cat_diary/core/media/media_repository.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final mediaStorageProvider = Provider<MediaStorage>((ref) {
  return MediaStorage();
});

final imageServiceProvider = Provider<ImageService>((ref) {
  return ImageService();
});

final mediaRepositoryProvider = Provider<MediaRepository>((ref) {
  return DriftMediaRepository(
    MediaDao(ref.watch(appDatabaseProvider)),
    ref.watch(mediaStorageProvider),
  );
});
