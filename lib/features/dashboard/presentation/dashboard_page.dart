import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/app/theme/app_spacing.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/cats/presentation/widgets/cat_avatar.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/records/domain/day_records.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/record_navigation.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_timeline.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:cat_diary/shared/providers/selected_date_provider.dart';
import 'package:cat_diary/shared/widgets/app_bottom_sheet.dart';
import 'package:cat_diary/shared/widgets/app_buttons.dart';
import 'package:cat_diary/shared/widgets/app_card.dart';
import 'package:cat_diary/shared/widgets/app_date_picker.dart';
import 'package:cat_diary/shared/widgets/app_date_switcher.dart';
import 'package:cat_diary/shared/widgets/app_empty_state.dart';
import 'package:cat_diary/shared/widgets/app_icon_badge.dart';
import 'package:cat_diary/shared/widgets/app_section_header.dart';
import 'package:cat_diary/shared/widgets/coming_soon_sheet.dart';
import 'package:cat_diary/shared/widgets/record_type_style.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class DashboardPage extends ConsumerWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(selectedDateProvider);
    final dateController = ref.read(selectedDateProvider.notifier);
    final isToday = AppDates.isToday(date);
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final records = ref.watch(dayRecordsProvider(date)).value;
    final cards = _buildRecordCards(records);
    final cat = ref.watch(primaryCatProvider).value;
    final mood = records == null || records.mood.isEmpty
        ? null
        : records.mood.first;

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          18,
          AppSpacing.page,
          AppSpacing.bottomInset,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _HomeHeader(avatarPath: cat?.avatarPath),
            const SizedBox(height: 20),
            AppDateSwitcher(
              date: date,
              onPrevious: dateController.previousDay,
              onNext: dateController.nextDay,
              onPick: () async {
                final picked = await showAppDatePicker(
                  context,
                  initialDate: date,
                );
                if (picked != null) {
                  dateController.select(picked);
                }
              },
            ),
            const SizedBox(height: 12),
            _TodayHero(
              key: const ValueKey<String>('today-hero'),
              isToday: isToday,
              mood: mood,
              onTap: () => openRecordEntry(
                context,
                type: RecordType.mood,
                day: date,
                recordId: mood?.id,
              ),
            ),
            const SizedBox(height: 22),
            AppSectionHeader(
              title: isToday ? '今日小档案' : '当日小档案',
              actionLabel: '查看全部 ›',
              onAction: () => context.go(AppRoutes.records),
            ),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: cards.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                mainAxisExtent: 118,
              ),
              itemBuilder: (context, index) {
                final card = cards[index];
                return _RecordCard(
                  key: ValueKey<String>('record-card-${card.type.name}'),
                  card: card,
                  onTap: () => _onRecordCardTap(context, card, date),
                );
              },
            ),
            const SizedBox(height: 22),
            AppSectionHeader(
              title: isToday ? '今天的时间轴' : '这一天的时间轴',
              actionLabel: '更多记录 ›',
              onAction: () => context.go(AppRoutes.records),
            ),
            _TimelineSection(date: date, isToday: isToday),
            const SizedBox(height: 10),
            Text(
              '${AppDates.shortDayLabel(date)} · 所有数据仅保存在本机',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(
                fontSize: 10.5,
                color: colors.muted.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TimelineSection extends ConsumerWidget {
  const _TimelineSection({required this.date, required this.isToday});

  final DateTime date;
  final bool isToday;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timeline = ref.watch(dayTimelineProvider(date));

    return timeline.when(
      data: (entries) {
        if (entries.isEmpty) {
          return AppCard(
            padding: EdgeInsets.zero,
            child: AppEmptyState(
              emoji: '🌷',
              title: isToday ? '今天还没有记录' : '这一天还没有记录',
              message: '从上面的快捷入口开始吧',
            ),
          );
        }
        return RecordTimeline(
          entries: entries,
          onTap: (entry) => openRecordEntry(
            context,
            type: entry.type,
            day: date,
            recordId: entry.recordId,
          ),
        );
      },
      loading: () => const AppCard(
        padding: EdgeInsets.zero,
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ),
      ),
      error: (error, stackTrace) => AppCard(
        padding: EdgeInsets.zero,
        child: const AppEmptyState(
          emoji: '🌧️',
          title: '记录暂时加载失败',
          message: '请稍后再试。',
        ),
      ),
    );
  }
}

List<_RecordCardData> _buildRecordCards(DayRecords? records) {
  final summary = records == null ? null : DaySummary.fromDayRecords(records);
  final entriesByType = <RecordType, List<RecordTimelineEntry>>{};
  if (records != null) {
    for (final entry in buildTimelineEntries(records)) {
      entriesByType
          .putIfAbsent(entry.type, () => <RecordTimelineEntry>[])
          .add(entry);
    }
  }

  return <_RecordCardData>[
    for (final type in quickRecordTypes)
      _buildRecordCard(
        type,
        summary,
        entriesByType[type] ?? const <RecordTimelineEntry>[],
      ),
  ];
}

_RecordCardData _buildRecordCard(
  RecordType type,
  DaySummary? summary,
  List<RecordTimelineEntry> entries,
) {
  final content = _cardContent(type, summary, entries);
  return _RecordCardData(
    type: type,
    entries: entries,
    value: content.value,
    unit: content.unit,
  );
}

({String? value, String? unit}) _cardContent(
  RecordType type,
  DaySummary? summary,
  List<RecordTimelineEntry> entries,
) {
  switch (type) {
    case RecordType.feeding:
      if (entries.isEmpty) {
        return (value: null, unit: null);
      }
      if (summary?.dryFoodOfferedG != null) {
        return (value: formatRecordNumber(summary!.dryFoodOfferedG), unit: 'g');
      }
      return (value: entries.first.detail, unit: null);
    case RecordType.water:
      if (entries.isEmpty) {
        return (value: null, unit: null);
      }
      if (summary?.directWaterMl != null) {
        return (value: formatRecordNumber(summary!.directWaterMl), unit: 'ml');
      }
      return (value: entries.first.detail, unit: null);
    case RecordType.litter:
      if (entries.isEmpty || summary?.urineCount == null) {
        return (value: null, unit: null);
      }
      return (
        value: '${summary!.urineCount} / ${summary.stoolCount}',
        unit: '次',
      );
    case RecordType.weight:
      if (summary?.latestWeightKg == null) {
        return (value: null, unit: null);
      }
      return (
        value: formatRecordNumber(summary!.latestWeightKg, digits: 2),
        unit: 'kg',
      );
    case RecordType.medication:
    case RecordType.mood:
    case RecordType.environment:
      return (value: entries.isEmpty ? null : entries.first.detail, unit: null);
    case RecordType.photo:
      return (value: '即将开放', unit: null);
    case RecordType.daily:
      return (value: null, unit: null);
  }
}

void _onRecordCardTap(
  BuildContext context,
  _RecordCardData card,
  DateTime day,
) {
  final type = card.type;
  if (!type.isCoreRecord) {
    showComingSoonSheet(
      context,
      title: '记录${type.label}',
      emoji: type.emoji,
      message: type.description,
    );
    return;
  }
  if (card.count <= 1) {
    openRecordEntry(
      context,
      type: type,
      day: day,
      recordId: card.count == 1 ? card.entries.first.recordId : null,
    );
    return;
  }
  _showRecordPicker(context, card, day);
}

Future<void> _showRecordPicker(
  BuildContext context,
  _RecordCardData card,
  DateTime day,
) async {
  final result = await showAppBottomSheet<_RecordPickerResult>(
    context,
    builder: (_) => _RecordPickerSheet(card: card),
  );
  if (result == null || !context.mounted) {
    return;
  }
  openRecordEntry(
    context,
    type: card.type,
    day: day,
    recordId: result.recordId,
  );
}

class _RecordCardData {
  const _RecordCardData({
    required this.type,
    required this.entries,
    this.value,
    this.unit,
  });

  final RecordType type;
  final List<RecordTimelineEntry> entries;
  final String? value;
  final String? unit;

  int get count => entries.length;

  String get hint {
    if (type == RecordType.photo) {
      return '后续版本开放';
    }
    if (count == 0) {
      return '点击添加';
    }
    if (count == 1) {
      return '点击修改';
    }
    return '共 $count 条 · 点击查看';
  }
}

class _RecordCard extends StatelessWidget {
  const _RecordCard({super.key, required this.card, required this.onTap});

  final _RecordCardData card;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final type = card.type;
    final hasValue = card.value != null;
    final isNumeric = card.unit != null;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.fromLTRB(13, 12, 12, 11),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              AppIconBadge(
                emoji: type.emoji,
                size: 30,
                background: type.tintOf(colors),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  type.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.bodySmall?.copyWith(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Icon(
                hasValue ? Icons.edit_rounded : Icons.add_rounded,
                size: 15,
                color: colors.primaryStrong.withValues(alpha: 0.75),
              ),
            ],
          ),
          const Spacer(),
          if (isNumeric)
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Flexible(
                  child: Text(
                    card.value!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.headlineSmall?.copyWith(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      height: 1.15,
                    ),
                  ),
                ),
                const SizedBox(width: 3),
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    card.unit!,
                    style: textTheme.bodySmall?.copyWith(fontSize: 11),
                  ),
                ),
              ],
            )
          else
            Text(
              card.value ?? '待记录',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: hasValue
                  ? textTheme.bodySmall?.copyWith(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    )
                  : textTheme.titleMedium?.copyWith(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: colors.muted,
                    ),
            ),
          const SizedBox(height: 3),
          Text(
            card.hint,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: textTheme.bodySmall?.copyWith(
              fontSize: 10.5,
              color: colors.muted.withValues(alpha: 0.9),
            ),
          ),
        ],
      ),
    );
  }
}

class _RecordPickerResult {
  const _RecordPickerResult.edit(int id) : recordId = id;

  const _RecordPickerResult.create() : recordId = null;

  final int? recordId;
}

class _RecordPickerSheet extends StatelessWidget {
  const _RecordPickerSheet({required this.card});

  final _RecordCardData card;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final type = card.type;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            AppIconBadge(
              emoji: type.emoji,
              size: 38,
              background: type.tintOf(colors),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('今天的${type.label}', style: textTheme.titleLarge),
                  const SizedBox(height: 2),
                  Text(
                    '共 ${card.count} 条记录，选择一条修改',
                    style: textTheme.bodySmall,
                  ),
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
        const SizedBox(height: 12),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              for (
                var index = 0;
                index < card.entries.length;
                index++
              ) ...<Widget>[
                _RecordPickerTile(
                  entry: card.entries[index],
                  onTap: () => Navigator.of(
                    context,
                  ).pop(_RecordPickerResult.edit(card.entries[index].recordId)),
                ),
                if (index != card.entries.length - 1)
                  Divider(
                    height: 1,
                    indent: 62,
                    endIndent: 14,
                    color: colors.border,
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        AppButton(
          label: '新增一条',
          icon: Icons.add_rounded,
          expand: true,
          onPressed: () =>
              Navigator.of(context).pop(const _RecordPickerResult.create()),
        ),
      ],
    );
  }
}

class _RecordPickerTile extends StatelessWidget {
  const _RecordPickerTile({required this.entry, required this.onTap});

  final RecordTimelineEntry entry;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: <Widget>[
            SizedBox(
              width: 46,
              child: Text(
                AppDates.timeLabel(entry.recordedAt),
                style: textTheme.bodySmall?.copyWith(fontSize: 11),
              ),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    entry.detail,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(fontSize: 12),
                  ),
                  if (entry.note?.isNotEmpty == true) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      '备注：${entry.note}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(
                        fontSize: 10.5,
                        color: colors.muted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: colors.muted),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  const _HomeHeader({required this.avatarPath});

  final String? avatarPath;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: <Widget>[
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '🐾 爱宠日记',
                style: textTheme.headlineSmall?.copyWith(
                  fontSize: 23,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                '记录它的每一天',
                style: textTheme.bodySmall?.copyWith(fontSize: 11.5),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12),
        Semantics(
          label: '猫咪头像',
          child: CatAvatar(
            avatarPath: avatarPath,
            size: 48,
            borderRadius: 17,
            background: colors.wash(colors.peach, opacity: 0.55),
          ),
        ),
      ],
    );
  }
}

class _TodayHero extends StatelessWidget {
  const _TodayHero({
    super.key,
    required this.isToday,
    required this.mood,
    required this.onTap,
  });

  final bool isToday;
  final MoodRecord? mood;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final hasMood = mood != null;
    final title = hasMood
        ? _moodTitle(mood!, isToday)
        : (isToday ? '今天过得怎么样？' : '这一天过得怎么样？');
    final subtitle = hasMood ? _moodSubtitle(mood!) : '记下吃饭、喝水和每个可爱瞬间';
    final actionLabel = hasMood ? '修改今日状态' : '填写今日状态';

    return Semantics(
      button: true,
      label: actionLabel,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: Stack(
          children: <Widget>[
            Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: <Color>[
                      colors.wash(colors.peach, opacity: 0.72),
                      colors.wash(colors.yellow, opacity: 0.48),
                    ],
                  ),
                ),
              ),
            ),
            Positioned(
              right: -28,
              top: -28,
              child: _HeroBubble(
                size: 104,
                color: colors.surface.withValues(alpha: 0.18),
              ),
            ),
            Positioned(
              right: 68,
              bottom: -36,
              child: _HeroBubble(
                size: 76,
                color: colors.primary.withValues(alpha: 0.1),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(17, 17, 8, 17),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleLarge,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            fontSize: 11.5,
                            height: 1.45,
                            color: colors.ink.withValues(alpha: 0.7),
                          ),
                        ),
                        const SizedBox(height: 12),
                        _HeroActionButton(label: actionLabel),
                      ],
                    ),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    _moodCatEmoji(mood),
                    style: const TextStyle(fontSize: 58, height: 1),
                  ),
                ],
              ),
            ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: onTap),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _moodTitle(MoodRecord mood, bool isToday) {
  final prefix = isToday ? '今天' : '这一天';
  return switch (_moodScore(mood)) {
    5 => '$prefix精神很好',
    4 => '$prefix状态不错',
    3 => '$prefix状态正常',
    2 => '$prefix有点没精神',
    1 => '$prefix状态很差',
    _ => '$prefix的状态',
  };
}

String _moodSubtitle(MoodRecord mood) {
  final note = mood.note?.trim();
  if (note == null || note.isEmpty) {
    return mood.displayDetail;
  }
  return '${mood.displayDetail} · $note';
}

/// 把精神状态、食欲、活动量和异常表现折算成 1–5，用于选择猫咪图案。
int? _moodScore(MoodRecord mood) {
  if (mood.moodLevel != null) {
    return mood.moodLevel;
  }
  if (mood.symptoms.isNotEmpty || mood.appetiteLevel == AppetiteLevel.refused) {
    return 1;
  }
  if (mood.appetiteLevel == AppetiteLevel.decreased ||
      mood.activityLevel == ActivityLevel.low) {
    return 2;
  }
  if (mood.activityLevel == ActivityLevel.veryActive) {
    return 5;
  }
  if (mood.activityLevel == ActivityLevel.active) {
    return 4;
  }
  if (mood.appetiteLevel == AppetiteLevel.increased ||
      mood.appetiteLevel == AppetiteLevel.normal ||
      mood.activityLevel == ActivityLevel.normal ||
      mood.activityLevel == ActivityLevel.quiet) {
    return 3;
  }
  return null;
}

String _moodCatEmoji(MoodRecord? mood) {
  if (mood == null) {
    return '🐈';
  }
  return switch (_moodScore(mood)) {
    5 => '😻',
    4 => '😸',
    3 => '🐱',
    2 => '😿',
    1 => '🙀',
    _ => '🐈',
  };
}

class _HeroBubble extends StatelessWidget {
  const _HeroBubble({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _HeroActionButton extends StatelessWidget {
  const _HeroActionButton({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.surface.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Text(
              label,
              style: textTheme.labelMedium?.copyWith(
                color: colors.primaryStrong,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 3),
            Icon(
              Icons.chevron_right_rounded,
              size: 15,
              color: colors.primaryStrong,
            ),
          ],
        ),
      ),
    );
  }
}
