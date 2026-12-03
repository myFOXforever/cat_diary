import 'dart:math' as math;

import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/records/domain/range_records.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';

class WeightPoint {
  const WeightPoint({required this.date, required this.weightKg});

  final DateTime date;
  final double weightKg;
}

class WeightTrend {
  const WeightTrend({
    required this.points,
    this.latestWeightKg,
    this.latestDate,
    this.changeKg,
  });

  final List<WeightPoint> points;
  final double? latestWeightKg;
  final DateTime? latestDate;
  final double? changeKg;

  bool get isEmpty => points.isEmpty;
}

class DailyValue {
  const DailyValue({required this.date, required this.value});

  final DateTime date;
  final double value;
}

class FeedingTrend {
  const FeedingTrend({
    required this.dailyOfferedG,
    this.averageOfferedG,
    this.totalKnownConsumedG,
    this.unknownIntakeCount = 0,
  });

  final List<DailyValue> dailyOfferedG;
  final double? averageOfferedG;
  final double? totalKnownConsumedG;
  final int unknownIntakeCount;

  bool get hasOfferedData => dailyOfferedG.isNotEmpty;
}

class WaterTrend {
  const WaterTrend({required this.dailyMl, this.averageMl, this.totalMl});

  final List<DailyValue> dailyMl;
  final double? averageMl;
  final double? totalMl;

  bool get isEmpty => dailyMl.isEmpty;
}

class LitterDayStat {
  const LitterDayStat({
    required this.date,
    required this.urine,
    required this.stool,
    required this.abnormal,
  });

  final DateTime date;
  final int urine;
  final int stool;
  final int abnormal;
}

class LitterTrend {
  const LitterTrend({
    required this.days,
    required this.totalUrine,
    required this.totalStool,
    required this.abnormalRecords,
  });

  final List<LitterDayStat> days;
  final int totalUrine;
  final int totalStool;
  final int abnormalRecords;

  bool get isEmpty => days.isEmpty;
}

class TrendStatistics {
  const TrendStatistics({
    required this.range,
    required this.weight,
    required this.feeding,
    required this.water,
    required this.litter,
  });

  factory TrendStatistics.fromRangeRecords(RangeRecords data) {
    return TrendStatistics(
      range: data.range,
      weight: _weightTrend(data.weight),
      feeding: _feedingTrend(data.feeding),
      water: _waterTrend(data.water),
      litter: _litterTrend(data.litter),
    );
  }

  final DayRange range;
  final WeightTrend weight;
  final FeedingTrend feeding;
  final WaterTrend water;
  final LitterTrend litter;

  bool get isEmpty =>
      weight.isEmpty &&
      !feeding.hasOfferedData &&
      water.isEmpty &&
      litter.isEmpty;

  static WeightTrend _weightTrend(List<WeightRecord> records) {
    final sorted = List<WeightRecord>.of(records)
      ..sort((a, b) => a.recordedAt.compareTo(b.recordedAt));
    final points = <WeightPoint>[
      for (final record in sorted)
        WeightPoint(date: record.recordedAt, weightKg: record.weightKg),
    ];
    if (points.isEmpty) {
      return const WeightTrend(points: <WeightPoint>[]);
    }
    final latest = points.last;
    return WeightTrend(
      points: points,
      latestWeightKg: latest.weightKg,
      latestDate: latest.date,
      changeKg: points.length > 1
          ? latest.weightKg - points.first.weightKg
          : null,
    );
  }

  static FeedingTrend _feedingTrend(List<FeedingRecord> records) {
    final offeredByDay = <String, double>{};
    var knownConsumed = 0.0;
    var hasKnownConsumed = false;
    var unknownIntakeCount = 0;

    for (final record in records) {
      if (record.foodType == FoodType.dryFood && record.offeredG != null) {
        final key = AppDates.isoDay(record.recordedAt);
        offeredByDay.update(
          key,
          (value) => value + record.offeredG!,
          ifAbsent: () => record.offeredG!,
        );
      }
      if (record.consumedKnown && record.consumedG != null) {
        hasKnownConsumed = true;
        knownConsumed += record.consumedG!;
      } else {
        unknownIntakeCount++;
      }
    }

    final daily =
        offeredByDay.entries
            .map(
              (entry) => DailyValue(
                date: DateTime.parse(entry.key),
                value: entry.value,
              ),
            )
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));
    final totalOffered = daily.fold<double>(
      0,
      (sum, point) => sum + point.value,
    );

    return FeedingTrend(
      dailyOfferedG: daily,
      averageOfferedG: daily.isEmpty ? null : totalOffered / daily.length,
      totalKnownConsumedG: hasKnownConsumed ? knownConsumed : null,
      unknownIntakeCount: unknownIntakeCount,
    );
  }

  static WaterTrend _waterTrend(List<WaterRecord> records) {
    final byDay = <String, double>{};
    for (final record in records) {
      if (record.source == WaterSource.direct &&
          record.measured &&
          record.amountMl != null) {
        final key = AppDates.isoDay(record.recordedAt);
        byDay.update(
          key,
          (value) => value + record.amountMl!,
          ifAbsent: () => record.amountMl!,
        );
      }
    }
    final daily =
        byDay.entries
            .map(
              (entry) => DailyValue(
                date: DateTime.parse(entry.key),
                value: entry.value,
              ),
            )
            .toList()
          ..sort((a, b) => a.date.compareTo(b.date));
    final total = daily.fold<double>(0, (sum, point) => sum + point.value);
    return WaterTrend(
      dailyMl: daily,
      averageMl: daily.isEmpty ? null : total / daily.length,
      totalMl: daily.isEmpty ? null : total,
    );
  }

  static LitterTrend _litterTrend(List<LitterRecord> records) {
    final byDay = <String, List<LitterRecord>>{};
    for (final record in records) {
      final key = AppDates.isoDay(record.recordedAt);
      byDay.putIfAbsent(key, () => <LitterRecord>[]).add(record);
    }
    final days = byDay.entries.map((entry) {
      final dayRecords = entry.value;
      return LitterDayStat(
        date: DateTime.parse(entry.key),
        urine: dayRecords
            .where((record) => record.litterType == LitterType.urine)
            .length,
        stool: dayRecords
            .where((record) => record.litterType == LitterType.stool)
            .length,
        abnormal: dayRecords
            .where((record) => record.abnormalities.isNotEmpty)
            .length,
      );
    }).toList()..sort((a, b) => a.date.compareTo(b.date));

    return LitterTrend(
      days: days,
      totalUrine: days.fold<int>(0, (sum, day) => sum + day.urine),
      totalStool: days.fold<int>(0, (sum, day) => sum + day.stool),
      abnormalRecords: days.fold<int>(0, (sum, day) => sum + day.abnormal),
    );
  }
}

double niceAxisInterval(double span, {int targetTicks = 3}) {
  if (span <= 0 || !span.isFinite) {
    return 1;
  }
  final raw = span / targetTicks;
  final magnitude = math
      .pow(10, (math.log(raw) / math.log(10)).floor())
      .toDouble();
  final normalized = raw / magnitude;
  final step = normalized <= 1
      ? 1
      : normalized <= 2
      ? 2
      : normalized <= 5
      ? 5
      : 10;
  return step * magnitude;
}
