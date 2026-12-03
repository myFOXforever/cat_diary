import 'package:cat_diary/app/theme/app_spacing.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/record_navigation.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_timeline.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:cat_diary/shared/providers/selected_date_provider.dart';
import 'package:cat_diary/shared/providers/ui_providers.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class RecordsPage extends ConsumerWidget {
  const RecordsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final date = ref.watch(selectedDateProvider);
    final preset = ref.watch(recordRangePresetProvider);
    final range = ref.watch(recordPageRangeProvider);
    final filter = ref.watch(recordFilterProvider);
    final dateController = ref.read(selectedDateProvider.notifier);
    final presetController = ref.read(recordRangePresetProvider.notifier);
    final filterController = ref.read(recordFilterProvider.notifier);
    final timelineAsync = ref.watch(rangeTimelineProvider(range));
    final allEntries = timelineAsync.value;
    final visibleEntries = allEntries
        ?.where((entry) => filter == null || entry.type == filter)
        .toList(growable: false);
    final showDate = !range.isSingleDay;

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
            const AppPageHeader(title: '日常记录', subtitle: '按时间整理每个瞬间'),
            if (preset != RecordRangePreset.all) ...<Widget>[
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
            ],
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  for (
                    var index = 0;
                    index < RecordRangePreset.values.length;
                    index++
                  )
                    Padding(
                      padding: EdgeInsets.only(left: index == 0 ? 0 : 7),
                      child: AppChoiceChip(
                        label: RecordRangePreset.values[index].label,
                        selected: preset == RecordRangePreset.values[index],
                        onSelected: () => presetController.select(
                          RecordRangePreset.values[index],
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  AppChoiceChip(
                    label: '全部',
                    selected: filter == null,
                    onSelected: () => filterController.select(null),
                  ),
                  for (final type in RecordType.values.where(
                    (type) => type.isCoreRecord,
                  ))
                    Padding(
                      padding: const EdgeInsets.only(left: 7),
                      child: AppChoiceChip(
                        label: type.label,
                        selected: filter == type,
                        onSelected: () => filterController.select(type),
                      ),
                    ),
                ],
              ),
            ),
            if (!range.isSingleDay) ...<Widget>[
              const SizedBox(height: 8),
              Text(
                preset == RecordRangePreset.all ? '全部时间' : '范围：${range.label}',
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontSize: 11),
              ),
            ],
            const SizedBox(height: 18),
            AppSectionHeader(
              title: filter == null ? '全部记录' : '${filter.label}记录',
              trailing: AppPill(
                label: visibleEntries == null
                    ? '—'
                    : '${visibleEntries.length} 条',
              ),
            ),
            _RecordsBody(
              filter: filter,
              showDate: showDate,
              timelineHasError: timelineAsync.hasError,
              entries: visibleEntries,
            ),
            const SizedBox(height: 10),
            Text(
              '点击记录可编辑、删除或管理照片。',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodySmall?.copyWith(fontSize: 10.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _RecordsBody extends StatelessWidget {
  const _RecordsBody({
    required this.filter,
    required this.showDate,
    required this.timelineHasError,
    required this.entries,
  });

  final RecordType? filter;
  final bool showDate;
  final bool timelineHasError;
  final List<RecordTimelineEntry>? entries;

  @override
  Widget build(BuildContext context) {
    if (timelineHasError && entries == null) {
      return const AppCard(
        padding: EdgeInsets.zero,
        child: AppEmptyState(
          emoji: '🌧️',
          title: '记录暂时加载失败',
          message: '请稍后再试。',
        ),
      );
    }
    if (entries == null) {
      return const AppCard(
        padding: EdgeInsets.zero,
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ),
      );
    }
    if (entries!.isEmpty) {
      return AppCard(
        padding: EdgeInsets.zero,
        child: AppEmptyState(
          emoji: '🔎',
          title: filter == null ? '还没有记录' : '还没有${filter!.label}记录',
          message: '换个日期或时间范围看看，或从右下角 + 添加一条。',
        ),
      );
    }
    return RecordTimeline(
      entries: entries!,
      showDate: showDate,
      onTap: (entry) => openRecordEntry(
        context,
        type: entry.type,
        day: entry.recordedAt,
        recordId: entry.recordId,
      ),
    );
  }
}
