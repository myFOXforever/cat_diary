import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/reminders/domain/reminder.dart';
import 'package:cat_diary/features/reminders/presentation/providers/reminder_providers.dart';
import 'package:cat_diary/features/reminders/presentation/reminder_form_sheet.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class RemindersPage extends ConsumerWidget {
  const RemindersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catId = ref.watch(primaryCatIdProvider);
    final reminders = ref.watch(remindersProvider);
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    Future<void> openForm({Reminder? reminder}) async {
      if (catId == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('还没有猫咪档案')));
        return;
      }
      await showReminderFormSheet(context, catId: catId, reminder: reminder);
    }

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('提醒设置'),
        actions: <Widget>[
          IconButton(
            onPressed: () => openForm(),
            tooltip: '新增提醒',
            icon: const Icon(Icons.add_alert_outlined),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        top: false,
        child: reminders.when(
          data: (items) {
            if (items.isEmpty) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
                child: AppCard(
                  child: AppEmptyState(
                    emoji: '⏰',
                    title: '还没有提醒',
                    message: '为喂食、饮水或用药设置一个本地提醒吧。',
                    action: AppButton(
                      label: '新增提醒',
                      icon: Icons.add_rounded,
                      onPressed: () => openForm(),
                    ),
                  ),
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
              itemCount: items.length + 1,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                if (index == items.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '提醒只在本机调度；修改时间或删除后会重新安排系统通知。',
                      textAlign: TextAlign.center,
                      style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                    ),
                  );
                }
                final reminder = items[index];
                return _ReminderTile(
                  reminder: reminder,
                  onEdit: () => openForm(reminder: reminder),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => Center(
            child: AppEmptyState(
              emoji: '🌧️',
              title: '提醒加载失败',
              message: '请稍后再试。',
            ),
          ),
        ),
      ),
    );
  }
}

class _ReminderTile extends ConsumerWidget {
  const _ReminderTile({required this.reminder, required this.onEdit});

  final Reminder reminder;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final time = TimeOfDay(
      hour: reminder.hour,
      minute: reminder.minute,
    ).format(context);

    return AppCard(
      onTap: onEdit,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SizedBox(
            width: 58,
            child: Text(
              time,
              style: textTheme.titleLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          AppIconBadge(
            emoji: reminder.type.emoji,
            size: 36,
            background: colors.wash(colors.sand, opacity: 0.45),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(reminder.title, style: textTheme.titleSmall),
                const SizedBox(height: 3),
                Text(
                  '${reminder.type.label} · '
                  '${ReminderWeekdays.describe(reminder.weekdaysMask)}',
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
                if (reminder.detail?.isNotEmpty == true) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    reminder.detail!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                  ),
                ],
              ],
            ),
          ),
          Switch.adaptive(
            value: reminder.enabled,
            onChanged: (value) => _setEnabled(context, ref, value),
          ),
        ],
      ),
    );
  }

  Future<void> _setEnabled(
    BuildContext context,
    WidgetRef ref,
    bool enabled,
  ) async {
    final scheduler = ref.read(reminderSchedulerProvider);
    final repository = ref.read(reminderRepositoryProvider);
    final messenger = ScaffoldMessenger.of(context);

    try {
      if (enabled) {
        final granted = await scheduler.requestPermission();
        if (!granted) {
          messenger.showSnackBar(
            const SnackBar(content: Text('通知权限未开启，无法启用提醒')),
          );
          return;
        }
      }
      await repository.setEnabled(reminder.id, enabled);
      if (enabled) {
        await scheduler.schedule(reminder.copyWith(enabled: true));
      } else {
        await scheduler.cancel(reminder);
      }
    } on Object {
      messenger.showSnackBar(const SnackBar(content: Text('提醒更新失败，请稍后再试')));
    }
  }
}

extension on ReminderType {
  String get emoji => switch (this) {
    ReminderType.feeding => '🍚',
    ReminderType.water => '💧',
    ReminderType.medication => '💊',
    ReminderType.other => '🔔',
  };
}
