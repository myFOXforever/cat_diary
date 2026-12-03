import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/widgets/app_bottom_sheet.dart';
import 'package:cat_diary/shared/widgets/app_buttons.dart';
import 'package:cat_diary/shared/widgets/app_icon_badge.dart';
import 'package:material_ui/material_ui.dart';

/// 工程骨架阶段统一的占位反馈，避免出现“看起来能保存、实际没保存”的假表单。
Future<void> showComingSoonSheet(
  BuildContext context, {
  required String title,
  required String message,
  String emoji = '🐾',
}) async {
  await showAppBottomSheet<void>(
    context,
    builder: (sheetContext) {
      final colors = sheetContext.catColors;
      final textTheme = Theme.of(sheetContext).textTheme;

      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            children: <Widget>[
              Expanded(child: Text(title, style: textTheme.titleLarge)),
              IconButton(
                onPressed: () => Navigator.of(sheetContext).pop(),
                tooltip: '关闭',
                icon: const Icon(Icons.close_rounded, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Center(
            child: AppIconBadge(
              emoji: emoji,
              size: 74,
              background: colors.wash(colors.peach, opacity: 0.5),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            '正在搭建中',
            textAlign: TextAlign.center,
            style: textTheme.titleMedium,
          ),
          const SizedBox(height: 6),
          Text(
            message,
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(height: 1.6),
          ),
          const SizedBox(height: 20),
          AppButton(
            label: '知道了',
            expand: true,
            onPressed: () => Navigator.of(sheetContext).pop(),
          ),
        ],
      );
    },
  );
}
