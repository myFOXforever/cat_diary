import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/environment_dao.dart';
import 'package:cat_diary/core/database/daos/medication_dao.dart';
import 'package:cat_diary/core/database/daos/mood_dao.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/environment/data/drift_environment_repository.dart';
import 'package:cat_diary/features/environment/domain/environment_record.dart';
import 'package:cat_diary/features/medication/data/drift_medication_repository.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:cat_diary/features/mood/data/drift_mood_repository.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/records/domain/day_records.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late int catId;
  late DriftMedicationRepository medication;
  late DriftMoodRepository mood;
  late DriftEnvironmentRepository environment;
  final day = DateTime(2026, 12, 3);

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    medication = DriftMedicationRepository(MedicationDao(database));
    mood = DriftMoodRepository(MoodDao(database));
    environment = DriftEnvironmentRepository(EnvironmentDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('用药记录支持增改查删与状态映射', () async {
    final id = await medication.create(
      catId,
      MedicationDraft(
        medicationName: '体内驱虫药',
        doseValue: 0.5,
        doseUnit: 'ml',
        route: '口服',
        status: MedicationStatus.done,
        recordedAt: DateTime(2026, 12, 3, 9),
        note: '饭后',
      ),
    );

    var record = await medication.getById(id);
    expect(record!.medicationName, '体内驱虫药');
    expect(record.doseValue, 0.5);
    expect(record.status, MedicationStatus.done);
    expect(await medication.watchForDay(catId, day).first, hasLength(1));

    await medication.update(
      id,
      MedicationDraft(
        medicationName: '体内驱虫药',
        status: MedicationStatus.skipped,
        recordedAt: DateTime(2026, 12, 3, 10),
      ),
    );
    record = await medication.getById(id);
    expect(record!.status, MedicationStatus.skipped);
    expect(record.doseValue, isNull);

    await medication.delete(id);
    expect(await medication.getById(id), isNull);
  });

  test('精神状态保存症状 JSON，并校验 1..5', () async {
    final id = await mood.create(
      catId,
      MoodDraft(
        moodLevel: 4,
        appetiteLevel: AppetiteLevel.normal,
        activityLevel: ActivityLevel.active,
        symptoms: const <MoodSymptom>[
          MoodSymptom.vomiting,
          MoodSymptom.itching,
        ],
        recordedAt: DateTime(2026, 12, 3, 11),
      ),
    );

    final record = await mood.getById(id);
    expect(record!.moodLevel, 4);
    expect(record.appetiteLevel, AppetiteLevel.normal);
    expect(record.activityLevel, ActivityLevel.active);
    expect(
      record.symptoms,
      containsAll(<MoodSymptom>[MoodSymptom.vomiting, MoodSymptom.itching]),
    );

    expect(
      () => mood.create(
        catId,
        MoodDraft(moodLevel: 6, recordedAt: DateTime(2026, 12, 3, 12)),
      ),
      throwsArgumentError,
    );
  });

  test('环境记录校验温湿度范围且至少一项', () async {
    final id = await environment.create(
      catId,
      EnvironmentDraft(
        temperatureC: 24.5,
        humidityPct: 55,
        source: EnvironmentSource.sensor,
        recordedAt: DateTime(2026, 12, 3, 12),
      ),
    );

    final record = await environment.getById(id);
    expect(record!.temperatureC, 24.5);
    expect(record.humidityPct, 55);
    expect(record.source, EnvironmentSource.sensor);
    expect(await environment.watchForDay(catId, day).first, hasLength(1));

    final weatherId = await environment.create(
      catId,
      EnvironmentDraft(
        temperatureC: 12.5,
        humidityPct: 48,
        source: EnvironmentSource.weather,
        recordedAt: DateTime(2026, 12, 3, 14),
      ),
    );
    final weatherRecord = await environment.getById(weatherId);
    expect(weatherRecord!.source, EnvironmentSource.weather);
    expect(weatherRecord.temperatureC, 12.5);
    expect(weatherRecord.humidityPct, 48);

    expect(
      () => environment.create(
        catId,
        EnvironmentDraft(
          source: EnvironmentSource.manual,
          recordedAt: DateTime(2026, 12, 3, 13),
        ),
      ),
      throwsArgumentError,
    );
    expect(
      () => environment.create(
        catId,
        EnvironmentDraft(
          humidityPct: 101,
          source: EnvironmentSource.manual,
          recordedAt: DateTime(2026, 12, 3, 13),
        ),
      ),
      throwsArgumentError,
    );
  });

  test('时间轴合并用药、精神和环境记录', () async {
    await medication.create(
      catId,
      MedicationDraft(
        medicationName: '滴耳液',
        status: MedicationStatus.done,
        recordedAt: DateTime(2026, 12, 3, 9),
      ),
    );
    await mood.create(
      catId,
      MoodDraft(moodLevel: 3, recordedAt: DateTime(2026, 12, 3, 10)),
    );
    await environment.create(
      catId,
      EnvironmentDraft(
        temperatureC: 23,
        source: EnvironmentSource.manual,
        recordedAt: DateTime(2026, 12, 3, 11),
      ),
    );

    final records = DayRecords(
      day: day,
      feeding: const [],
      water: const [],
      litter: const [],
      weight: const [],
      medication: await medication.watchForDay(catId, day).first,
      mood: await mood.watchForDay(catId, day).first,
      environment: await environment.watchForDay(catId, day).first,
    );
    final timeline = buildTimelineEntries(records);

    expect(timeline, hasLength(3));
    expect(timeline.first.type, RecordType.environment);
    expect(timeline[1].type, RecordType.mood);
    expect(timeline.last.type, RecordType.medication);
    expect(records.isEmpty, isFalse);
  });
}
