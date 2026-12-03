import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/reminders/domain/reminder.dart';
import 'package:cat_diary/features/reminders/presentation/providers/reminder_providers.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showReminderFormSheet(
  BuildContext context, {
  required int catId,
  Reminder? reminder,
}) {
  return showAppBottomSheet<void>(
    context,
    builder: (_) => ReminderFormSheet(catId: catId, reminder: reminder),
  );
}

class ReminderFormSheet extends ConsumerStatefulWidget {
  const ReminderFormSheet({super.key, required this.catId, this.reminder});

  final int catId;
  final Reminder? reminder;

  @override
  ConsumerState<ReminderFormSheet> createState() => _ReminderFormSheetState();
}

class _ReminderFormSheetState extends ConsumerState<ReminderFormSheet> {
  late final TextEditingController _titleController;
  late final TextEditingController _detailController;

  late ReminderType _type;
  late int _hour;
  late int _minute;
  late int _weekdaysMask;
  late bool _enabled;
  bool _saving = false;

  bool get _isEditing => widget.reminder != null;

  @override
  void initState() {
    super.initState();
    final reminder = widget.reminder;
    _type = reminder?.type ?? ReminderType.feeding;
    _hour = reminder?.hour ?? 9;
    _minute = reminder?.minute ?? 0;
    _weekdaysMask = reminder?.weekdaysMask ?? ReminderWeekdays.all;
    _enabled = reminder?.enabled ?? true;
    _titleController = TextEditingController(text: reminder?.title ?? '喂食提醒');
    _detailController = TextEditingController(text: reminder?.detail ?? '');
  }

  @override
  void dispose() {
    _titleController.dispose();
    _detailController.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: _hour, minute: _minute),
      helpText: '选择提醒时间',
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() {
      _hour = picked.hour;
      _minute = picked.minute;
    });
  }

  Future<void> _save() async {
    final title = _titleController.text.trim();
    if (title.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请输入提醒标题')));
      return;
    }
    if (_weekdaysMask & ReminderWeekdays.all == 0) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('至少选择一个提醒日')));
      return;
    }

    final scheduler = ref.read(reminderSchedulerProvider);
    var enabled = _enabled;
    var permissionDenied = false;
    if (enabled) {
      try {
        final granted = await scheduler.requestPermission();
        if (!granted) {
          enabled = false;
          permissionDenied = true;
        }
      } on Object {
        enabled = false;
        permissionDenied = true;
      }
    }

    final draft = ReminderDraft(
      type: _type,
      title: title,
      detail: _detailController.text,
      hour: _hour,
      minute: _minute,
      weekdaysMask: _weekdaysMask,
      enabled: enabled,
    );

    if (!mounted) {
      return;
    }
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final repository = ref.read(reminderRepositoryProvider);
      final int id;
      if (widget.reminder == null) {
        id = await repository.create(widget.catId, draft);
      } else {
        id = widget.reminder!.id;
        await repository.update(id, draft);
      }
      final saved = await repository.getById(id);
      if (saved == null) {
        throw StateError('提醒保存失败');
      }

      var notificationFailed = false;
      try {
        if (saved.enabled) {
          await scheduler.schedule(saved);
        } else {
          await scheduler.cancel(saved);
        }
      } on Object {
        notificationFailed = true;
      }

      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            notificationFailed
                ? '提醒已保存，但通知调度失败'
                : permissionDenied
                ? '提醒已保存但通知权限未开启，已保持关闭'
                : '提醒已保存',
          ),
        ),
      );
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('保存失败，请稍后再试')));
    }
  }

  Future<void> _delete() async {
    final reminder = widget.reminder;
    if (reminder == null) {
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('删除提醒？'),
        content: const Text('删除后不会再触发通知。'),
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
    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(reminderSchedulerProvider).cancel(reminder);
      await ref.read(reminderRepositoryProvider).delete(reminder.id);
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(const SnackBar(content: Text('提醒已删除')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('删除失败，请稍后再试')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    _isEditing ? '编辑提醒' : '新增提醒',
                    style: textTheme.titleLarge,
                  ),
                  const SizedBox(height: 3),
                  Text('由系统在本地调度，不需要联网', style: textTheme.bodySmall),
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
        const SizedBox(height: 16),
        AppTextField(
          key: const Key('reminder-title-field'),
          label: '提醒标题',
          controller: _titleController,
          hint: '例如：晚餐喂食',
          textInputAction: TextInputAction.next,
        ),
        const SizedBox(height: 16),
        AppChoiceField<ReminderType>(
          label: '提醒类型',
          value: _type,
          options: const <AppChoiceOption<ReminderType>>[
            AppChoiceOption(label: '喂食', value: ReminderType.feeding),
            AppChoiceOption(label: '饮水', value: ReminderType.water),
            AppChoiceOption(label: '用药', value: ReminderType.medication),
            AppChoiceOption(label: '其他', value: ReminderType.other),
          ],
          onChanged: (value) => setState(() => _type = value),
        ),
        const SizedBox(height: 16),
        AppPickerField(
          label: '提醒时间',
          value: TimeOfDay(hour: _hour, minute: _minute).format(context),
          icon: Icons.access_time_rounded,
          onTap: _pickTime,
        ),
        const SizedBox(height: 16),
        Text(
          '重复日期',
          style: textTheme.bodySmall?.copyWith(
            color: colors.muted,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Wrap(
          spacing: 7,
          runSpacing: 8,
          children: <Widget>[
            for (var weekday = 1; weekday <= 7; weekday++)
              AppChoiceChip(
                label: ReminderWeekdays.labels[weekday - 1],
                selected: ReminderWeekdays.isSelected(_weekdaysMask, weekday),
                onSelected: () => setState(
                  () => _weekdaysMask = ReminderWeekdays.toggle(
                    _weekdaysMask,
                    weekday,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        SwitchListTile.adaptive(
          contentPadding: EdgeInsets.zero,
          value: _enabled,
          onChanged: (value) => setState(() => _enabled = value),
          title: Text('启用提醒', style: textTheme.titleSmall),
          subtitle: Text(
            '保存时会申请通知权限',
            style: textTheme.bodySmall?.copyWith(fontSize: 11),
          ),
        ),
        const SizedBox(height: 8),
        AppTextField(
          label: '提醒内容（选填）',
          controller: _detailController,
          hint: '例如：该添猫粮啦',
          maxLines: 2,
          textInputAction: TextInputAction.newline,
        ),
        const SizedBox(height: 20),
        AppButton(
          key: const Key('reminder-save-button'),
          label: _saving ? '保存中…' : '保存提醒',
          icon: Icons.notifications_active_outlined,
          expand: true,
          onPressed: _saving ? null : _save,
        ),
        if (_isEditing) ...<Widget>[
          const SizedBox(height: 6),
          TextButton(
            onPressed: _saving ? null : _delete,
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.error,
            ),
            child: const Text('删除提醒'),
          ),
        ],
      ],
    );
  }
}
