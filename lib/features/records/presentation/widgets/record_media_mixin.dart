import 'package:cat_diary/core/media/media_attachment_manager.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/media/media_providers.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_section.dart';
import 'package:cat_diary/shared/widgets/app_card.dart';
import 'package:cat_diary/shared/widgets/app_section_header.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

mixin RecordMediaFormMixin<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  late final MediaAttachmentManager recordMediaManager;
  MediaOwnerType? _mediaOwnerType;

  void initRecordMedia({
    required MediaOwnerType ownerType,
    required int? ownerId,
  }) {
    _mediaOwnerType = ownerType;
    recordMediaManager = MediaAttachmentManager(
      repository: ref.read(mediaRepositoryProvider),
      imageService: ref.read(imageServiceProvider),
      storage: ref.read(mediaStorageProvider),
      ownerType: ownerType,
      ownerId: ownerId,
    )..load();
  }

  Future<void> applyRecordMedia({required int catId, required int recordId}) {
    return recordMediaManager.apply(catId: catId, recordId: recordId);
  }

  Future<void> deleteRecordMedia(int recordId) async {
    final ownerType = _mediaOwnerType;
    if (ownerType == null) {
      return;
    }
    await recordMediaManager.deleteAll(recordId);
  }

  void disposeRecordMedia() {
    recordMediaManager.dispose();
  }

  Widget buildRecordMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const SizedBox(height: 20),
        const AppSectionHeader(title: '照片'),
        AppCard(child: RecordMediaSection(manager: recordMediaManager)),
      ],
    );
  }
}
