import 'package:intl/intl.dart';

/// 日期展示统一走这里，避免各页面出现不同格式。
abstract final class AppDates {
  static const List<String> _weekdays = <String>[
    '星期一',
    '星期二',
    '星期三',
    '星期四',
    '星期五',
    '星期六',
    '星期日',
  ];

  /// 2026年12月1日 · 星期二
  static String dayLabel(DateTime date) {
    return '${date.year}年${date.month}月${date.day}日 · '
        '${_weekdays[date.weekday - 1]}';
  }

  /// 2026年12月1日
  static String shortDayLabel(DateTime date) {
    return '${date.year}年${date.month}月${date.day}日';
  }

  /// 12月1日
  static String monthDayLabel(DateTime date) {
    return '${date.month}月${date.day}日';
  }

  /// 18:30
  static String timeLabel(DateTime date) {
    return DateFormat('HH:mm').format(date);
  }

  /// 写入 daily_notes.local_date 的格式。
  static String isoDay(DateTime date) {
    return DateFormat('yyyy-MM-dd').format(date);
  }

  static bool isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  static bool isToday(DateTime date) => isSameDay(date, DateTime.now());

  /// 本地日界线：当天 00:00（含）。
  static DateTime startOfDay(DateTime date) =>
      DateTime(date.year, date.month, date.day);

  /// 本地日界线：次日 00:00（不含）。
  static DateTime endOfDayExclusive(DateTime date) =>
      DateTime(date.year, date.month, date.day + 1);

  static int startOfDayMs(DateTime date) =>
      startOfDay(date).millisecondsSinceEpoch;

  static int endOfDayExclusiveMs(DateTime date) =>
      endOfDayExclusive(date).millisecondsSinceEpoch;
}
