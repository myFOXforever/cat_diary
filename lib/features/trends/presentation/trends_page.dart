import 'dart:math' as math;

import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/app/theme/app_spacing.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/trends/domain/trend_statistics.dart';
import 'package:cat_diary/features/trends/presentation/providers/trend_providers.dart';
import 'package:cat_diary/shared/providers/ui_providers.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class TrendsPage extends ConsumerWidget {
  const TrendsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedRange = ref.watch(trendRangeProvider);
    final rangeController = ref.read(trendRangeProvider.notifier);
    final dayRange = ref.watch(trendDayRangeProvider);
    final statistics = ref.watch(trendStatisticsProvider);
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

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
            const AppPageHeader(title: '健康趋势', subtitle: '用变化了解日常'),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: <Widget>[
                  for (var index = 0; index < TrendRange.values.length; index++)
                    Padding(
                      padding: EdgeInsets.only(left: index == 0 ? 0 : 7),
                      child: AppChoiceChip(
                        label: TrendRange.values[index].label,
                        selected: selectedRange == TrendRange.values[index],
                        onSelected: () =>
                            rangeController.select(TrendRange.values[index]),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              selectedRange == TrendRange.all
                  ? '全部时间'
                  : '${dayRange.label} · 只展示真实记录',
              style: textTheme.bodySmall?.copyWith(fontSize: 11),
            ),
            const SizedBox(height: 18),
            statistics.when(
              data: (stats) => Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  _WeightCard(trend: stats.weight),
                  const SizedBox(height: 10),
                  _FeedingCard(trend: stats.feeding),
                  const SizedBox(height: 10),
                  _WaterCard(trend: stats.water),
                  const SizedBox(height: 10),
                  _LitterCard(trend: stats.litter),
                  const SizedBox(height: 14),
                  AppCard(
                    showShadow: false,
                    color: colors.wash(colors.green, opacity: 0.35),
                    borderColor: Colors.transparent,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Icon(
                          Icons.check_circle_outline_rounded,
                          size: 17,
                          color: colors.primaryStrong,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '趋势只使用真实记录；未记录的日期保持空值，不会按 0 处理。',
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
              ),
              loading: () => const AppCard(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                ),
              ),
              error: (error, stackTrace) => const AppCard(
                child: AppEmptyState(
                  emoji: '🌧️',
                  title: '趋势数据加载失败',
                  message: '请稍后再试。',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _WeightCard extends StatelessWidget {
  const _WeightCard({required this.trend});

  final WeightTrend trend;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return _TrendCard(
      emoji: '⚖️',
      title: '体重变化',
      trailing: AppPill(
        label: trend.latestWeightKg == null
            ? '暂无数据'
            : '最近 ${formatRecordNumber(trend.latestWeightKg, digits: 2)} kg',
      ),
      child: trend.isEmpty
          ? const _TrendEmpty(text: '完成称重后，这里会显示真实体重曲线。')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                SizedBox(height: 170, child: _WeightLineChart(trend: trend)),
                const SizedBox(height: 10),
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        '${trend.points.length} 次称重',
                        style: textTheme.bodySmall?.copyWith(fontSize: 11),
                      ),
                    ),
                    if (trend.changeKg != null)
                      Text(
                        '较区间首条 ${_signedWeight(trend.changeKg!)}',
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 11,
                          color: colors.primaryStrong,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                  ],
                ),
              ],
            ),
    );
  }
}

class _FeedingCard extends StatelessWidget {
  const _FeedingCard({required this.trend});

  final FeedingTrend trend;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return _TrendCard(
      emoji: '🍚',
      title: '每日饮食',
      trailing: AppPill(
        label: trend.averageOfferedG == null
            ? '暂无数据'
            : '日均 ${formatRecordNumber(trend.averageOfferedG)} g',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (trend.hasOfferedData)
            SizedBox(
              height: 145,
              child: _DailyBarChart(
                values: trend.dailyOfferedG,
                unit: 'g',
                color: colors.primary,
              ),
            )
          else
            const _TrendEmpty(text: '记录猫粮投放量后，这里会按天汇总。'),
          const SizedBox(height: 10),
          Text(
            '已知摄入合计：'
            '${trend.totalKnownConsumedG == null ? '—' : '${formatRecordNumber(trend.totalKnownConsumedG)} g'}'
            ' · 摄入未知 ${trend.unknownIntakeCount} 条',
            style: textTheme.bodySmall?.copyWith(fontSize: 11),
          ),
          const SizedBox(height: 3),
          Text(
            '只统计填写了投放量的干粮；缺失日期不补 0。',
            style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}

class _WaterCard extends StatelessWidget {
  const _WaterCard({required this.trend});

  final WaterTrend trend;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return _TrendCard(
      emoji: '💧',
      title: '饮水趋势',
      trailing: AppPill(
        label: trend.averageMl == null
            ? '暂无数据'
            : '日均 ${formatRecordNumber(trend.averageMl)} ml',
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (!trend.isEmpty)
            SizedBox(
              height: 145,
              child: _DailyBarChart(
                values: trend.dailyMl,
                unit: 'ml',
                color: colors.blue,
              ),
            )
          else
            const _TrendEmpty(text: '积累已测量的主动饮水后，这里会显示变化。'),
          const SizedBox(height: 10),
          Text(
            '合计 ${trend.totalMl == null ? '—' : '${formatRecordNumber(trend.totalMl)} ml'}'
            ' · ${trend.dailyMl.length} 天有数据',
            style: textTheme.bodySmall?.copyWith(fontSize: 11),
          ),
          const SizedBox(height: 3),
          Text(
            '仅统计“已测量”的主动饮水；湿粮摄水和未测量记录不计入。',
            style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}

class _LitterCard extends StatelessWidget {
  const _LitterCard({required this.trend});

  final LitterTrend trend;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return _TrendCard(
      emoji: '🚽',
      title: '排泄统计',
      trailing: AppPill(
        label: trend.isEmpty
            ? '暂无数据'
            : '排尿 ${trend.totalUrine} · 排便 ${trend.totalStool}',
      ),
      child: trend.isEmpty
          ? const _TrendEmpty(text: '记录排泄后，这里会汇总次数和异常标记。')
          : Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: _MiniStat(
                        label: '排尿',
                        value: '${trend.totalUrine}',
                        unit: '次',
                        accent: colors.blue,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _MiniStat(
                        label: '排便',
                        value: '${trend.totalStool}',
                        unit: '次',
                        accent: colors.sand,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: _MiniStat(
                        label: '异常记录',
                        value: '${trend.abnormalRecords}',
                        unit: '条',
                        accent: colors.pink,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '${trend.days.length} 天有记录；没有记录的日期不视为 0 次。',
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
              ],
            ),
    );
  }
}

class _TrendCard extends StatelessWidget {
  const _TrendCard({
    required this.emoji,
    required this.title,
    required this.child,
    this.trailing,
  });

  final String emoji;
  final String title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return AppCard(
      padding: const EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(emoji, style: const TextStyle(fontSize: 17)),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  title,
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
          const SizedBox(height: 11),
          child,
        ],
      ),
    );
  }
}

class _TrendEmpty extends StatelessWidget {
  const _TrendEmpty({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      height: 84,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: colors.wash(colors.sand, opacity: 0.32),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: textTheme.bodySmall?.copyWith(fontSize: 11),
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.label,
    required this.value,
    required this.unit,
    required this.accent,
  });

  final String label;
  final String value;
  final String unit;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: colors.wash(accent, opacity: 0.35),
        borderRadius: BorderRadius.circular(13),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(label, style: textTheme.bodySmall?.copyWith(fontSize: 10.5)),
          const SizedBox(height: 2),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: <Widget>[
              Text(
                value,
                style: textTheme.titleLarge?.copyWith(
                  fontSize: 19,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(width: 3),
              Padding(
                padding: const EdgeInsets.only(bottom: 2),
                child: Text(
                  unit,
                  style: textTheme.bodySmall?.copyWith(fontSize: 10),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _WeightLineChart extends StatelessWidget {
  const _WeightLineChart({required this.trend});

  final WeightTrend trend;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final points = trend.points;
    final isSinglePoint = points.length == 1;
    final spots = <FlSpot>[
      for (var index = 0; index < points.length; index++)
        FlSpot(index.toDouble(), points[index].weightKg),
    ];
    final weights = points.map((point) => point.weightKg);
    final rawMin = weights.reduce(math.min);
    final rawMax = weights.reduce(math.max);
    final padding = math.max(0.2, (rawMax - rawMin) * 0.25);
    final minY = rawMin - padding;
    final maxY = rawMax + padding;
    final minX = isSinglePoint ? -1.0 : 0.0;
    final maxX = isSinglePoint ? 1.0 : (points.length - 1).toDouble();
    final labelStep = math.max(1, (points.length / 4).ceil());
    final yInterval = niceAxisInterval(maxY - minY);

    return LineChart(
      LineChartData(
        minX: minX,
        maxX: maxX,
        minY: minY,
        maxY: maxY,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: yInterval,
          getDrawingHorizontalLine: (value) =>
              FlLine(color: colors.border, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 44,
              interval: yInterval,
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                space: 6,
                child: Text(
                  formatRecordNumber(value, digits: 1),
                  style: textTheme.bodySmall?.copyWith(fontSize: 9.5),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              interval: 1,
              getTitlesWidget: (value, meta) {
                final index = value.round();
                if (isSinglePoint) {
                  if (value.abs() > 0.01) {
                    return const SizedBox.shrink();
                  }
                } else if (index < 0 ||
                    index >= points.length ||
                    (points.length > 4 &&
                        index % labelStep != 0 &&
                        index != points.length - 1)) {
                  return const SizedBox.shrink();
                }
                final date = isSinglePoint
                    ? points.first.date
                    : points[index].date;
                return SideTitleWidget(
                  meta: meta,
                  space: 8,
                  child: Text(
                    AppDates.monthDayLabel(date),
                    style: textTheme.bodySmall?.copyWith(fontSize: 9.5),
                  ),
                );
              },
            ),
          ),
        ),
        lineBarsData: <LineChartBarData>[
          LineChartBarData(
            spots: spots,
            isCurved: true,
            barWidth: 3,
            color: colors.primaryStrong,
            dotData: const FlDotData(show: true),
            belowBarData: BarAreaData(
              show: true,
              color: colors.primary.withValues(alpha: 0.12),
            ),
          ),
        ],
      ),
    );
  }
}

class _DailyBarChart extends StatelessWidget {
  const _DailyBarChart({
    required this.values,
    required this.unit,
    required this.color,
  });

  final List<DailyValue> values;
  final String unit;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final maxValue = values.fold<double>(
      0,
      (max, item) => math.max(max, item.value),
    );
    final maxY = math.max(1.0, maxValue * 1.2);
    final barWidth = values.length > 30
        ? 4.0
        : values.length > 14
        ? 7.0
        : 16.0;
    final labelStep = math.max(1, (values.length / 4).ceil());

    return BarChart(
      BarChartData(
        minY: 0,
        maxY: maxY,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval: niceAxisInterval(maxY),
          getDrawingHorizontalLine: (value) =>
              FlLine(color: colors.border, strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        barTouchData: BarTouchData(enabled: true),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 44,
              interval: niceAxisInterval(maxY),
              getTitlesWidget: (value, meta) => SideTitleWidget(
                meta: meta,
                space: 6,
                child: Text(
                  '${formatRecordNumber(value, digits: 0)}$unit',
                  style: textTheme.bodySmall?.copyWith(fontSize: 9),
                ),
              ),
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              interval: 1,
              getTitlesWidget: (value, meta) {
                final index = value.round();
                if (index < 0 ||
                    index >= values.length ||
                    (values.length > 4 &&
                        index % labelStep != 0 &&
                        index != values.length - 1)) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  meta: meta,
                  space: 8,
                  child: Text(
                    AppDates.monthDayLabel(values[index].date),
                    style: textTheme.bodySmall?.copyWith(fontSize: 9),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: <BarChartGroupData>[
          for (var index = 0; index < values.length; index++)
            BarChartGroupData(
              x: index,
              barRods: <BarChartRodData>[
                BarChartRodData(
                  toY: values[index].value,
                  width: barWidth,
                  color: color,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(4),
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

String _signedWeight(double value) {
  final prefix = value > 0 ? '+' : '';
  return '$prefix${formatRecordNumber(value, digits: 2)} kg';
}
