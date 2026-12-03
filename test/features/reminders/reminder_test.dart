import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/reminder_dao.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/reminders/data/drift_reminder_repository.dart';
import 'package:cat_diary/features/reminders/data/local_reminder_scheduler.dart';
import 'package:cat_diary/features/reminders/domain/reminder.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:timezone/data/latest.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

void main() {
  late AppDatabase database;
  late DriftReminderRepository repository;
  late int catId;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    repository = DriftReminderRepository(ReminderDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('星期掩码可以选择、取消并生成可读标签', () {
    var mask = ReminderWeekdays.all;
    expect(ReminderWeekdays.describe(mask), '每天');

    mask = ReminderWeekdays.toggle(mask, 7);
    expect(ReminderWeekdays.isSelected(mask, 7), isFalse);
    expect(ReminderWeekdays.isSelected(mask, 1), isTrue);
    expect(ReminderWeekdays.describe(mask), isNot('每天'));

    mask = ReminderWeekdays.toggle(mask, 7);
    expect(mask, ReminderWeekdays.all);
  });

  test('提醒支持新增、更新、启停与删除', () async {
    final id = await repository.create(
      catId,
      const ReminderDraft(
        type: ReminderType.feeding,
        title: '晚餐喂食',
        hour: 18,
        minute: 30,
        weekdaysMask: ReminderWeekdays.all,
        enabled: true,
      ),
    );

    var reminders = await repository.watchAll(catId).first;
    expect(reminders, hasLength(1));
    expect(reminders.single.title, '晚餐喂食');
    expect(reminders.single.hour, 18);
    expect(reminders.single.enabled, isTrue);

    await repository.update(
      id,
      const ReminderDraft(
        type: ReminderType.water,
        title: '换水',
        detail: '清洗水碗',
        hour: 9,
        minute: 0,
        weekdaysMask: 0x1F,
        enabled: true,
      ),
    );
    var reminder = await repository.getById(id);
    expect(reminder!.type, ReminderType.water);
    expect(reminder.detail, '清洗水碗');
    expect(ReminderWeekdays.describe(reminder.weekdaysMask), '周一、周二、周三、周四、周五');

    await repository.setEnabled(id, false);
    reminder = await repository.getById(id);
    expect(reminder!.enabled, isFalse);
    expect(await repository.getEnabledReminders(), isEmpty);

    await repository.delete(id);
    expect(await repository.getById(id), isNull);
  });

  test('下一次提醒日期按星期和时刻计算', () {
    tz_data.initializeTimeZones();
    final location = tz.getLocation('Asia/Shanghai');
    final thursdayMorning = tz.TZDateTime(location, 2026, 12, 3, 10);

    final monday = LocalReminderScheduler.nextWeeklyDate(
      now: thursdayMorning,
      weekday: DateTime.monday,
      hour: 9,
      minute: 0,
    );
    expect(monday!.weekday, DateTime.monday);
    expect(monday.day, 7);
    expect(monday.hour, 9);

    final laterToday = LocalReminderScheduler.nextWeeklyDate(
      now: tz.TZDateTime(location, 2026, 12, 3, 8),
      weekday: DateTime.thursday,
      hour: 9,
      minute: 0,
    );
    expect(laterToday!.day, 3);
    expect(laterToday.hour, 9);
  });
}
