enum ReminderType {
  feeding('喂食'),
  water('饮水'),
  medication('用药'),
  other('其他');

  const ReminderType(this.label);

  final String label;

  String get databaseValue => name.toUpperCase();

  static ReminderType fromDatabase(String value) {
    return switch (value) {
      'FEEDING' => ReminderType.feeding,
      'WATER' => ReminderType.water,
      'MEDICATION' => ReminderType.medication,
      _ => ReminderType.other,
    };
  }
}

abstract final class ReminderWeekdays {
  static const int all = 0x7F;

  static const List<String> labels = <String>[
    '周一',
    '周二',
    '周三',
    '周四',
    '周五',
    '周六',
    '周日',
  ];

  /// 周一为 bit 0，周日为 bit 6。
  static bool isSelected(int mask, int weekday) {
    return (mask & (1 << (weekday - 1))) != 0;
  }

  static int toggle(int mask, int weekday) {
    return mask ^ (1 << (weekday - 1));
  }

  static String describe(int mask) {
    if (mask & all == all) {
      return '每天';
    }
    final selected = <String>[
      for (var weekday = 1; weekday <= 7; weekday++)
        if (isSelected(mask, weekday)) labels[weekday - 1],
    ];
    return selected.isEmpty ? '未选择' : selected.join('、');
  }
}

class Reminder {
  const Reminder({
    required this.id,
    required this.catId,
    required this.type,
    required this.title,
    required this.hour,
    required this.minute,
    required this.weekdaysMask,
    required this.enabled,
    required this.createdAt,
    this.detail,
  });

  final int id;
  final int catId;
  final ReminderType type;
  final String title;
  final String? detail;
  final int hour;
  final int minute;
  final int weekdaysMask;
  final bool enabled;
  final DateTime createdAt;

  Reminder copyWith({bool? enabled}) {
    return Reminder(
      id: id,
      catId: catId,
      type: type,
      title: title,
      detail: detail,
      hour: hour,
      minute: minute,
      weekdaysMask: weekdaysMask,
      enabled: enabled ?? this.enabled,
      createdAt: createdAt,
    );
  }
}

class ReminderDraft {
  const ReminderDraft({
    required this.type,
    required this.title,
    required this.hour,
    required this.minute,
    required this.weekdaysMask,
    required this.enabled,
    this.detail,
  });

  final ReminderType type;
  final String title;
  final String? detail;
  final int hour;
  final int minute;
  final int weekdaysMask;
  final bool enabled;
}
