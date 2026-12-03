import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:material_ui/material_ui.dart';

/// 本地日期闭区间，例如 2026-11-27 至 2026-12-03。
@immutable
class DayRange {
  DayRange({required DateTime startDay, required DateTime endDay})
    : startDay = AppDates.startOfDay(startDay),
      endDay = AppDates.startOfDay(endDay);

  factory DayRange.day(DateTime day) {
    final normalized = AppDates.startOfDay(day);
    return DayRange(startDay: normalized, endDay: normalized);
  }

  factory DayRange.lastDays(int count, {required DateTime anchor}) {
    assert(count > 0);
    final end = AppDates.startOfDay(anchor);
    final start = DateTime(end.year, end.month, end.day - count + 1);
    return DayRange(startDay: start, endDay: end);
  }

  factory DayRange.all({required DateTime anchor}) {
    return DayRange(
      startDay: DateTime(2020),
      endDay: AppDates.startOfDay(anchor),
    );
  }

  final DateTime startDay;

  /// 含当天。
  final DateTime endDay;

  DateTime get start => AppDates.startOfDay(startDay);

  DateTime get endExclusive => AppDates.endOfDayExclusive(endDay);

  int get startMs => start.millisecondsSinceEpoch;

  int get endExclusiveMs => endExclusive.millisecondsSinceEpoch;

  int get days => endDay.difference(startDay).inDays + 1;

  bool get isSingleDay => startDay == endDay;

  bool contains(DateTime value) {
    final date = AppDates.startOfDay(value);
    return !date.isBefore(startDay) && !date.isAfter(endDay);
  }

  String get label {
    if (isSingleDay) {
      return AppDates.shortDayLabel(startDay);
    }
    return '${AppDates.monthDayLabel(startDay)} – '
        '${AppDates.monthDayLabel(endDay)}';
  }

  @override
  bool operator ==(Object other) {
    return other is DayRange &&
        other.startDay == startDay &&
        other.endDay == endDay;
  }

  @override
  int get hashCode => Object.hash(startDay, endDay);
}
