import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/widgets/app_card.dart';
import 'package:material_ui/material_ui.dart';

/// 首页摘要卡。
///
/// [value] 为 `null` 时展示“待记录”，用于严格区分“未记录”和“记录为 0”。
class AppStatTile extends StatelessWidget {
  const AppStatTile({
    super.key,
    required this.emoji,
    required this.label,
    this.value,
    this.unit,
  });

  final String emoji;
  final String label;
  final String? value;
  final String? unit;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final isPlaceholder = value == null;

    return AppCard(
      padding: const EdgeInsets.all(13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(emoji, style: const TextStyle(fontSize: 19, height: 1)),
          const SizedBox(height: 6),
          Text(label, style: textTheme.bodySmall?.copyWith(fontSize: 11)),
          const SizedBox(height: 1),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(
                value ?? '待记录',
                style: isPlaceholder
                    ? textTheme.titleMedium?.copyWith(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: colors.muted,
                      )
                    : textTheme.headlineSmall?.copyWith(
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                        height: 1.2,
                      ),
              ),
              if (unit != null && !isPlaceholder) ...<Widget>[
                const SizedBox(width: 3),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    unit!,
                    style: textTheme.bodySmall?.copyWith(fontSize: 11),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
