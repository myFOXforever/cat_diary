import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/photo_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/photo/data/drift_photo_repository.dart';
import 'package:cat_diary/features/photo/domain/photo_record.dart';
import 'package:cat_diary/features/records/domain/day_records.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late int catId;
  late DriftPhotoRepository repository;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    repository = DriftPhotoRepository(PhotoDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('独立照片记录支持按日/区间查询与 CRUD', () async {
    final firstId = await repository.create(
      catId,
      PhotoRecordDraft(recordedAt: DateTime(2026, 12, 3, 9), note: '今天的便便'),
    );
    await repository.create(
      catId,
      PhotoRecordDraft(recordedAt: DateTime(2026, 12, 1, 9)),
    );

    final dayRecords = await repository
        .watchForDay(catId, DateTime(2026, 12, 3))
        .first;
    expect(dayRecords, hasLength(1));
    expect(dayRecords.single.note, '今天的便便');

    final rangeRecords = await repository
        .watchRange(
          catId,
          DayRange(
            startDay: DateTime(2026, 12, 1),
            endDay: DateTime(2026, 12, 3),
          ),
        )
        .first;
    expect(rangeRecords, hasLength(2));

    await repository.update(
      firstId,
      PhotoRecordDraft(recordedAt: DateTime(2026, 12, 3, 10), note: '复查照片'),
    );
    var record = await repository.getById(firstId);
    expect(record!.note, '复查照片');

    await repository.delete(firstId);
    expect(await repository.getById(firstId), isNull);
  });

  test('照片记录会进入当日时间轴', () async {
    await repository.create(
      catId,
      PhotoRecordDraft(recordedAt: DateTime(2026, 12, 3, 9), note: '可爱瞬间'),
    );
    final photos = await repository
        .watchForDay(catId, DateTime(2026, 12, 3))
        .first;
    final entries = buildTimelineEntries(
      DayRecords(
        day: DateTime(2026, 12, 3),
        feeding: const [],
        water: const [],
        litter: const [],
        weight: const [],
        photos: photos,
      ),
    );
    expect(entries, hasLength(1));
    expect(entries.single.type, RecordType.photo);
    expect(entries.single.note, '可爱瞬间');
  });
}
