import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:cat_diary/shared/widgets/app_bottom_sheet.dart';
import 'package:cat_diary/shared/widgets/app_buttons.dart';
import 'package:cat_diary/shared/widgets/app_card.dart';
import 'package:cat_diary/shared/widgets/app_icon_badge.dart';
import 'package:cat_diary/features/records/presentation/record_navigation.dart';
import 'package:cat_diary/shared/widgets/record_type_style.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showQuickRecordSheet(
  BuildContext context, {
  required DateTime day,
}) async {
  final selected = await showAppBottomSheet<RecordType>(
    context,
    builder: (_) => const QuickRecordSheet(),
  );
  if (selected == null || !context.mounted) {
    return;
  }
  openRecordEntry(context, type: selected, day: day);
}

/// 记录类型选择器。
///
/// 饮食/饮水/排泄/体重会进入真实表单；其余类型暂时展示说明。
class QuickRecordSheet extends StatefulWidget {
  const QuickRecordSheet({super.key});

  @override
  State<QuickRecordSheet> createState() => _QuickRecordSheetState();
}

class _QuickRecordSheetState extends State<QuickRecordSheet> {
  RecordType? _selected;

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    if (selected == null) {
      return _Picker(
        onSelected: (type) {
          if (type.isCoreRecord) {
            Navigator.of(context).pop(type);
            return;
          }
          setState(() => _selected = type);
        },
      );
    }
    return _Detail(
      type: selected,
      onBack: () => setState(() => _selected = null),
    );
  }
}

class _Picker extends StatelessWidget {
  const _Picker({required this.onSelected});

  final ValueChanged<RecordType> onSelected;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('想记录什么？', style: textTheme.titleLarge),
                  const SizedBox(height: 3),
                  Text('为猫咪记下这一刻', style: textTheme.bodySmall),
                ],
              ),
            ),
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              tooltip: '关闭',
              icon: const Icon(Icons.close_rounded, size: 20),
            ),
          ],
        ),
        const SizedBox(height: 14),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemCount: quickRecordTypes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            mainAxisExtent: 76,
          ),
          itemBuilder: (context, index) {
            final type = quickRecordTypes[index];
            return _RecordTypeTile(type: type, onTap: () => onSelected(type));
          },
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.wash(colors.yellow, opacity: 0.35),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(
                Icons.auto_awesome_rounded,
                size: 16,
                color: colors.primaryStrong,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '饮食、饮水、排泄、体重、用药、状态和环境已经可以记录；照片记录与每日状态会在后续版本开放。',
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 11.5,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RecordTypeTile extends StatelessWidget {
  const _RecordTypeTile({required this.type, required this.onTap});

  final RecordType type;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Material(
      color: type.tintOf(colors),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Text(type.emoji, style: const TextStyle(fontSize: 22, height: 1)),
              const SizedBox(height: 5),
              Text(
                type.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.labelMedium?.copyWith(
                  color: colors.ink,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail({required this.type, required this.onBack});

  final RecordType type;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          children: <Widget>[
            IconButton(
              onPressed: onBack,
              tooltip: '返回记录类型',
              icon: const Icon(Icons.arrow_back_rounded, size: 20),
            ),
            Expanded(
              child: Text('记录${type.label}', style: textTheme.titleLarge),
            ),
            IconButton(
              onPressed: () => Navigator.of(context).pop(),
              tooltip: '关闭',
              icon: const Icon(Icons.close_rounded, size: 20),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Center(
          child: AppIconBadge(
            emoji: type.emoji,
            size: 76,
            background: type.tintOf(colors),
          ),
        ),
        const SizedBox(height: 16),
        Text(
          type.label,
          textAlign: TextAlign.center,
          style: textTheme.headlineSmall,
        ),
        const SizedBox(height: 8),
        Text(
          type.description,
          textAlign: TextAlign.center,
          style: textTheme.bodySmall?.copyWith(height: 1.6),
        ),
        const SizedBox(height: 18),
        AppCard(
          showShadow: false,
          color: colors.wash(colors.sand, opacity: 0.35),
          borderColor: Colors.transparent,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(
                Icons.info_outline_rounded,
                size: 17,
                color: colors.primaryStrong,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '这个记录类型会在后续迭代接入，保存后首页摘要和时间轴会同步更新。',
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 11.5,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        AppButton(
          label: '返回选择',
          variant: AppButtonVariant.secondary,
          expand: true,
          onPressed: onBack,
        ),
      ],
    );
  }
}
