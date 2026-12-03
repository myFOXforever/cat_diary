abstract final class DatabaseTables {
  /// 用户数据表（不含 sqlite_sequence 等内部表）。
  static const List<String> all = <String>[
    'cats',
    'food_catalog',
    'feeding_records',
    'water_records',
    'litter_records',
    'weight_records',
    'medications',
    'medication_records',
    'mood_records',
    'environment_records',
    'media_attachments',
    'medical_records',
    'photo_records',
    'daily_notes',
    'reminders',
  ];
}
