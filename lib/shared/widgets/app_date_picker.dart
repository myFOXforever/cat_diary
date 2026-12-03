import 'package:material_ui/material_ui.dart';

/// 统一日期选择。
///
/// 默认不允许选择未来日期；生日等场景可通过 [firstDate] 放宽起始范围。
Future<DateTime?> showAppDatePicker(
  BuildContext context, {
  required DateTime initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
  String helpText = '选择日期',
}) {
  final today = DateUtils.dateOnly(DateTime.now());
  final minDate = DateUtils.dateOnly(firstDate ?? DateTime(2020));
  final maxDate = DateUtils.dateOnly(lastDate ?? today);

  var safeInitialDate = DateUtils.dateOnly(initialDate);
  if (safeInitialDate.isBefore(minDate)) {
    safeInitialDate = minDate;
  }
  if (safeInitialDate.isAfter(maxDate)) {
    safeInitialDate = maxDate;
  }

  return showDatePicker(
    context: context,
    initialDate: safeInitialDate,
    firstDate: minDate,
    lastDate: maxDate,
    helpText: helpText,
    cancelText: '取消',
    confirmText: '确定',
    useRootNavigator: true,
  );
}
