import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// 首页和记录页共享的“正在查看的那一天”。
///
/// 只保留本地日期（00:00），避免时间部分影响同一天判断。
final selectedDateProvider = NotifierProvider<SelectedDateController, DateTime>(
  SelectedDateController.new,
);

class SelectedDateController extends Notifier<DateTime> {
  @override
  DateTime build() => _today();

  static DateTime _today() => DateUtils.dateOnly(DateTime.now());

  void select(DateTime date) {
    final normalized = DateUtils.dateOnly(date);
    final today = _today();
    state = normalized.isAfter(today) ? today : normalized;
  }

  void previousDay() {
    state = DateTime(state.year, state.month, state.day - 1);
  }

  void nextDay() {
    final next = DateTime(state.year, state.month, state.day + 1);
    if (!next.isAfter(_today())) {
      state = next;
    }
  }

  void goToToday() => state = _today();
}
