import 'package:cat_diary/features/reminders/domain/reminder.dart';
import 'package:cat_diary/features/reminders/domain/reminder_scheduler.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

class LocalReminderScheduler implements ReminderScheduler {
  LocalReminderScheduler({FlutterLocalNotificationsPlugin? plugin})
    : _plugin = plugin ?? FlutterLocalNotificationsPlugin();

  final FlutterLocalNotificationsPlugin _plugin;
  bool _initialized = false;

  @override
  Future<void> initialize() async {
    if (_initialized) {
      return;
    }
    tz_data.initializeTimeZones();
    try {
      final timezone = await FlutterTimezone.getLocalTimezone();
      tz.setLocalLocation(tz.getLocation(timezone.identifier));
    } on Object {
      // 无法识别 IANA 时区时保留 timezone 包默认值；提醒仍会按本地偏移调度。
    }
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('ic_notification'),
        iOS: DarwinInitializationSettings(),
      ),
    );
    _initialized = true;
  }

  @override
  Future<bool> requestPermission() async {
    await initialize();
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    final androidResult = await android?.requestNotificationsPermission();
    if (androidResult != null) {
      return androidResult;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    final iosResult = await ios?.requestPermissions(
      alert: true,
      badge: true,
      sound: true,
    );
    return iosResult ?? true;
  }

  @override
  Future<void> schedule(Reminder reminder) async {
    await initialize();
    await cancel(reminder);
    if (!reminder.enabled ||
        reminder.weekdaysMask & ReminderWeekdays.all == 0) {
      return;
    }

    final now = tz.TZDateTime.now(tz.local);
    for (var weekday = 1; weekday <= 7; weekday++) {
      if (!ReminderWeekdays.isSelected(reminder.weekdaysMask, weekday)) {
        continue;
      }
      final scheduled = nextWeeklyDate(
        now: now,
        weekday: weekday,
        hour: reminder.hour,
        minute: reminder.minute,
      );
      if (scheduled == null) {
        continue;
      }
      await _plugin.zonedSchedule(
        id: _notificationId(reminder.id, weekday),
        title: reminder.title,
        body: reminder.detail ?? '${reminder.type.label}时间到了',
        scheduledDate: scheduled,
        notificationDetails: const NotificationDetails(
          android: AndroidNotificationDetails(
            'cat_diary_reminders',
            '猫咪提醒',
            channelDescription: '喂食、饮水与用药提醒',
            importance: Importance.high,
            priority: Priority.high,
            icon: 'ic_notification',
          ),
          iOS: DarwinNotificationDetails(),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
      );
    }
  }

  @override
  Future<void> cancel(Reminder reminder) async {
    await initialize();
    for (var weekday = 1; weekday <= 7; weekday++) {
      await _plugin.cancel(id: _notificationId(reminder.id, weekday));
    }
  }

  @override
  Future<void> rescheduleAll(List<Reminder> reminders) async {
    await initialize();
    for (final reminder in reminders) {
      try {
        await schedule(reminder);
      } on Object {
        // 单条调度失败不影响其他提醒。
      }
    }
  }

  static int _notificationId(int reminderId, int weekday) {
    return (reminderId % 100000000) * 10 + weekday;
  }

  /// 纯时间计算，供测试验证；返回下一次满足星期和时刻的本地时间。
  static tz.TZDateTime? nextWeeklyDate({
    required tz.TZDateTime now,
    required int weekday,
    required int hour,
    required int minute,
  }) {
    var candidate = tz.TZDateTime(
      now.location,
      now.year,
      now.month,
      now.day,
      hour,
      minute,
    );
    for (var offset = 0; offset < 8; offset++) {
      if (candidate.weekday == weekday && candidate.isAfter(now)) {
        return candidate;
      }
      candidate = tz.TZDateTime(
        now.location,
        candidate.year,
        candidate.month,
        candidate.day + 1,
        hour,
        minute,
      );
    }
    return null;
  }
}
