import 'dart:io';

import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/media/media_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// 猫咪头像：有照片时显示照片，没有时回退到 🐱。
class CatAvatar extends ConsumerStatefulWidget {
  const CatAvatar({
    super.key,
    required this.avatarPath,
    this.size = 48,
    this.background,
    this.borderRadius,
  });

  final String? avatarPath;
  final double size;
  final Color? background;

  /// 为空时显示圆形头像；传入半径后显示圆角方形头像。
  final double? borderRadius;

  @override
  ConsumerState<CatAvatar> createState() => _CatAvatarState();
}

class _CatAvatarState extends ConsumerState<CatAvatar> {
  Future<File>? _fileFuture;

  @override
  void initState() {
    super.initState();
    _loadPath(widget.avatarPath);
  }

  @override
  void didUpdateWidget(CatAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.avatarPath != widget.avatarPath) {
      _loadPath(widget.avatarPath);
    }
  }

  void _loadPath(String? path) {
    if (path == null || path.trim().isEmpty) {
      _fileFuture = null;
      return;
    }
    _fileFuture = ref.read(mediaStorageProvider).resolveFile(path);
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final placeholder = Text(
      '🐱',
      style: TextStyle(fontSize: widget.size * 0.52, height: 1),
    );

    return Container(
      width: widget.size,
      height: widget.size,
      alignment: Alignment.center,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: widget.background ?? colors.wash(colors.peach, opacity: 0.55),
        shape: widget.borderRadius == null
            ? BoxShape.circle
            : BoxShape.rectangle,
        borderRadius: widget.borderRadius == null
            ? null
            : BorderRadius.circular(widget.borderRadius!),
      ),
      child: _fileFuture == null
          ? placeholder
          : FutureBuilder<File>(
              future: _fileFuture,
              builder: (context, snapshot) {
                final file = snapshot.data;
                if (file == null) {
                  return placeholder;
                }
                return Image.file(
                  file,
                  width: widget.size,
                  height: widget.size,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => placeholder,
                );
              },
            ),
    );
  }
}
