import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/trends/domain/trend_statistics.dart';
import 'package:cat_diary/shared/providers/ui_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final trendDayRangeProvider = Provider<DayRange>((ref) {
  final selected = ref.watch(trendRangeProvider);
  final anchor = DateTime.now();
  return switch (selected) {
    TrendRange.week => DayRange.lastDays(7, anchor: anchor),
    TrendRange.month => DayRange.lastDays(30, anchor: anchor),
    TrendRange.quarter => DayRange.lastDays(90, anchor: anchor),
    TrendRange.all => DayRange.all(anchor: anchor),
  };
});

final trendStatisticsProvider =
    Provider.autoDispose<AsyncValue<TrendStatistics>>((ref) {
      final range = ref.watch(trendDayRangeProvider);
      return ref
          .watch(rangeRecordsProvider(range))
          .whenData(TrendStatistics.fromRangeRecords);
    });
