import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/app/theme/app_spacing.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/shared/widgets/app_pill.dart';
import 'package:material_ui/material_ui.dart';

class AppDateSwitcher extends StatelessWidget {
  const AppDateSwitcher({
    super.key,
    required this.date,
    required this.onPrevious,
    required this.onNext,
    required this.onPick,
  });

  final DateTime date;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final isToday = AppDates.isToday(date);

    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: colors.border),
      ),
      child: Row(
        children: <Widget>[
          _ArrowButton(
            icon: Icons.chevron_left_rounded,
            semanticLabel: '前一天',
            onTap: onPrevious,
          ),
          Expanded(
            child: Semantics(
              button: true,
              label: '选择日期，当前为${AppDates.shortDayLabel(date)}',
              child: InkWell(
                onTap: onPick,
                borderRadius: BorderRadius.circular(AppRadius.control),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 9,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: <Widget>[
                      Flexible(
                        child: Text(
                          AppDates.dayLabel(date),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.labelMedium?.copyWith(
                            color: colors.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      if (isToday) ...<Widget>[
                        const SizedBox(width: 6),
                        const AppPill(label: '今天'),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
          _ArrowButton(
            icon: Icons.chevron_right_rounded,
            semanticLabel: '后一天',
            onTap: isToday ? null : onNext,
          ),
        ],
      ),
    );
  }
}

class _ArrowButton extends StatelessWidget {
  const _ArrowButton({
    required this.icon,
    required this.semanticLabel,
    this.onTap,
  });

  final IconData icon;
  final String semanticLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;

    return IconButton(
      onPressed: onTap,
      tooltip: semanticLabel,
      icon: Icon(icon, size: 21),
      color: colors.ink,
      disabledColor: colors.border,
      visualDensity: VisualDensity.compact,
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      padding: EdgeInsets.zero,
    );
  }
}
