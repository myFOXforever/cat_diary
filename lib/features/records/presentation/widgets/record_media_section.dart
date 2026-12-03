import 'dart:io';

import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/media/media_attachment_manager.dart';
import 'package:material_ui/material_ui.dart';

class RecordMediaSection extends StatelessWidget {
  const RecordMediaSection({super.key, required this.manager});

  final MediaAttachmentManager manager;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: manager,
      builder: (context, _) {
        final colors = context.catColors;
        final textTheme = Theme.of(context).textTheme;
        final existing = manager.visibleExisting;
        final pending = manager.pending;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            if (manager.loading) ...<Widget>[
              const LinearProgressIndicator(minHeight: 2),
              const SizedBox(height: 10),
            ],
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                for (final attachment in existing)
                  _MediaThumbnail(
                    file: manager.fileForExisting(attachment.id),
                    onRemove: () => manager.removeExisting(attachment.id),
                  ),
                for (var index = 0; index < pending.length; index++)
                  _MediaThumbnail(
                    file: manager.fileForPending(pending[index]),
                    onRemove: () => manager.removePendingAt(index),
                  ),
                if (manager.totalCount < 9)
                  _AddMediaTile(
                    onTap: () async {
                      try {
                        await manager.addImages();
                      } on Object {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('图片选择失败，请稍后再试')),
                          );
                        }
                      }
                    },
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '图片会压缩后复制到应用私有目录；最多 9 张。',
              style: textTheme.bodySmall?.copyWith(
                fontSize: 11,
                color: colors.muted,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _MediaThumbnail extends StatelessWidget {
  const _MediaThumbnail({required this.file, required this.onRemove});

  final File? file;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: SizedBox(
            width: 84,
            height: 84,
            child: file == null
                ? ColoredBox(color: colors.surfaceAlt)
                : Image.file(
                    file!,
                    fit: BoxFit.cover,
                    cacheWidth: 240,
                    errorBuilder: (context, error, stackTrace) => ColoredBox(
                      color: colors.surfaceAlt,
                      child: Icon(
                        Icons.broken_image_outlined,
                        color: colors.muted,
                      ),
                    ),
                  ),
          ),
        ),
        Positioned(
          right: -6,
          top: -6,
          child: Material(
            color: colors.ink,
            shape: const CircleBorder(),
            child: InkWell(
              customBorder: const CircleBorder(),
              onTap: onRemove,
              child: Padding(
                padding: const EdgeInsets.all(4),
                child: Icon(
                  Icons.close_rounded,
                  size: 14,
                  color: colors.background,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _AddMediaTile extends StatelessWidget {
  const _AddMediaTile({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    return Material(
      color: colors.surfaceAlt,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: colors.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          width: 84,
          height: 84,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                Icons.add_photo_alternate_outlined,
                size: 22,
                color: colors.primaryStrong,
              ),
              const SizedBox(height: 4),
              Text(
                '添加照片',
                style: Theme.of(
                  context,
                ).textTheme.labelSmall?.copyWith(color: colors.primaryStrong),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
