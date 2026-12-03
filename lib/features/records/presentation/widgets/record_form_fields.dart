import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/shared/widgets/app_buttons.dart';
import 'package:cat_diary/shared/widgets/app_date_picker.dart';
import 'package:cat_diary/shared/widgets/app_picker_field.dart';
import 'package:material_ui/material_ui.dart';

DateTime defaultRecordedAt(DateTime selectedDay) {
  final now = DateTime.now();
  if (AppDates.isSameDay(selectedDay, now)) {
    return now;
  }
  return DateTime(selectedDay.year, selectedDay.month, selectedDay.day, 12);
}

double? parseRecordNumber(String? text) {
  final normalized = text?.trim().replaceAll(',', '.') ?? '';
  if (normalized.isEmpty) {
    return null;
  }
  return double.tryParse(normalized);
}

String? validateOptionalNumber(String? text) {
  final normalized = text?.trim() ?? '';
  if (normalized.isEmpty) {
    return null;
  }
  if (parseRecordNumber(normalized) == null) {
    return '请输入有效数字';
  }
  return null;
}

String? validateOptionalNonNegative(String? text) {
  final error = validateOptionalNumber(text);
  if (error != null) {
    return error;
  }
  final value = parseRecordNumber(text);
  if (value != null && value < 0) {
    return '不能为负数';
  }
  return null;
}

String? validateRequiredAmount(String? text, {String label = '数值'}) {
  final normalized = text?.trim() ?? '';
  if (normalized.isEmpty) {
    return '请输入$label';
  }
  final value = parseRecordNumber(normalized);
  if (value == null) {
    return '请输入有效数字';
  }
  if (value < 0) {
    return '不能为负数';
  }
  return null;
}

class RecordWhenFields extends StatelessWidget {
  const RecordWhenFields({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final DateTime value;
  final ValueChanged<DateTime> onChanged;

  Future<void> _pickDate(BuildContext context) async {
    final picked = await showAppDatePicker(
      context,
      initialDate: value,
      firstDate: DateTime(2020),
      helpText: '选择记录日期',
    );
    if (picked == null) {
      return;
    }
    onChanged(
      DateTime(picked.year, picked.month, picked.day, value.hour, value.minute),
    );
  }

  Future<void> _pickTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(value),
      helpText: '选择记录时间',
    );
    if (picked == null) {
      return;
    }
    onChanged(
      DateTime(value.year, value.month, value.day, picked.hour, picked.minute),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Expanded(
          child: AppPickerField(
            label: '日期',
            value: AppDates.shortDayLabel(value),
            icon: Icons.calendar_today_outlined,
            onTap: () => _pickDate(context),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AppPickerField(
            label: '时间',
            value: AppDates.timeLabel(value),
            icon: Icons.schedule_rounded,
            onTap: () => _pickTime(context),
          ),
        ),
      ],
    );
  }
}

class RecordFormScaffold extends StatelessWidget {
  const RecordFormScaffold({
    super.key,
    required this.title,
    required this.formKey,
    required this.children,
    required this.saving,
    required this.onSave,
    this.onDelete,
    this.footer = '记录只保存在本机，不会上传到网络。',
  });

  final String title;
  final GlobalKey<FormState> formKey;
  final List<Widget> children;
  final bool saving;
  final VoidCallback onSave;
  final VoidCallback? onDelete;
  final String footer;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: Text(title),
        actions: <Widget>[
          if (onDelete != null)
            IconButton(
              key: const Key('record-delete-button'),
              onPressed: saving ? null : onDelete,
              tooltip: '删除记录',
              icon: const Icon(Icons.delete_outline_rounded),
            ),
          TextButton(
            key: const Key('record-save-button'),
            onPressed: saving ? null : onSave,
            child: saving
                ? const SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Text('保存'),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 48),
            children: <Widget>[
              ...children,
              const SizedBox(height: 24),
              AppButton(
                label: saving ? '保存中…' : '保存记录',
                icon: Icons.check_rounded,
                expand: true,
                onPressed: saving ? null : onSave,
              ),
              const SizedBox(height: 12),
              Text(
                footer,
                textAlign: TextAlign.center,
                style: textTheme.bodySmall?.copyWith(fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Future<bool> confirmDeleteRecord(
  BuildContext context, {
  required String typeLabel,
}) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: Text('删除$typeLabel记录？'),
      content: const Text('删除后无法恢复。'),
      actions: <Widget>[
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(false),
          child: const Text('取消'),
        ),
        TextButton(
          onPressed: () => Navigator.of(dialogContext).pop(true),
          style: TextButton.styleFrom(
            foregroundColor: Theme.of(dialogContext).colorScheme.error,
          ),
          child: const Text('删除'),
        ),
      ],
    ),
  );
  return result ?? false;
}
