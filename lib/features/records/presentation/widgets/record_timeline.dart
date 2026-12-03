import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/shared/widgets/app_card.dart';
import 'package:cat_diary/shared/widgets/app_icon_badge.dart';
import 'package:cat_diary/shared/widgets/record_type_style.dart';
import 'package:material_ui/material_ui.dart';

class RecordTimeline extends StatelessWidget {
  const RecordTimeline({
    super.key,
    required this.entries,
    required this.onTap,
    this.showDate = false,
  });

  final List<RecordTimelineEntry> entries;
  final ValueChanged<RecordTimelineEntry> onTap;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          for (var index = 0; index < entries.length; index++) ...<Widget>[
            _TimelineTile(
              key: ValueKey<String>(
                'timeline-${entries[index].type.name}-${entries[index].recordId}',
              ),
              entry: entries[index],
              showDate: showDate,
              onTap: () => onTap(entries[index]),
            ),
            if (index != entries.length - 1)
              Divider(
                height: 1,
                indent: 84,
                endIndent: 14,
                color: colors.border,
              ),
          ],
        ],
      ),
    );
  }
}

class _TimelineTile extends StatelessWidget {
  const _TimelineTile({
    super.key,
    required this.entry,
    required this.onTap,
    required this.showDate,
  });

  final RecordTimelineEntry entry;
  final VoidCallback onTap;
  final bool showDate;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SizedBox(
              width: showDate ? 48 : 42,
              child: Padding(
                padding: const EdgeInsets.only(top: 4),
                child: showDate
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Text(
                            AppDates.monthDayLabel(entry.recordedAt),
                            style: textTheme.bodySmall?.copyWith(fontSize: 10),
                          ),
                          Text(
                            AppDates.timeLabel(entry.recordedAt),
                            style: textTheme.bodySmall?.copyWith(fontSize: 11),
                          ),
                        ],
                      )
                    : Text(
                        AppDates.timeLabel(entry.recordedAt),
                        style: textTheme.bodySmall?.copyWith(fontSize: 11),
                      ),
              ),
            ),
            AppIconBadge(
              emoji: entry.type.emoji,
              size: 31,
              background: entry.type.tintOf(colors),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(entry.type.label, style: textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    entry.detail,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(fontSize: 11),
                  ),
                  if (entry.note?.isNotEmpty == true) ...<Widget>[
                    const SizedBox(height: 3),
                    Text(
                      '备注：${entry.note}',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 10.5,
                        color: colors.muted.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Icon(
                Icons.chevron_right_rounded,
                size: 18,
                color: colors.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
