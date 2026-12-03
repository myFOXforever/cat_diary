import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/medical_dao.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/medical/data/drift_medical_repository.dart';
import 'package:cat_diary/features/medical/domain/medical_record.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late int catId;
  late DriftMedicalRepository repository;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    catId = (await DriftCatRepository(CatDao(database)).ensureDefaultCat()).id;
    repository = DriftMedicalRepository(MedicalDao(database));
  });

  tearDown(() async {
    await database.close();
  });

  test('病历支持新增、更新、查询和删除', () async {
    final id = await repository.create(
      catId,
      MedicalRecordDraft(
        visitAt: DateTime(2026, 12, 3, 10),
        title: '呕吐就诊',
        clinic: '测试宠物医院',
        veterinarian: '李医生',
        diagnosis: '急性肠胃炎',
        treatment: '补液、止吐',
        medicationsText: '止吐药 0.5 ml',
        followUpAt: DateTime(2026, 12, 10),
        note: '回家观察食欲',
      ),
    );

    var record = await repository.getById(id);
    expect(record!.title, '呕吐就诊');
    expect(record.diagnosis, '急性肠胃炎');
    expect(record.followUpAt, DateTime(2026, 12, 10));
    expect(await repository.watchAll(catId).first, hasLength(1));

    await repository.update(
      id,
      MedicalRecordDraft(
        visitAt: DateTime(2026, 12, 4, 9),
        title: '复诊',
        diagnosis: '恢复良好',
      ),
    );
    record = await repository.getById(id);
    expect(record!.title, '复诊');
    expect(record.diagnosis, '恢复良好');
    expect(record.clinic, isNull);
    expect(record.followUpAt, isNull);

    await repository.delete(id);
    expect(await repository.getById(id), isNull);
  });

  test('病历标题不能为空', () {
    expect(
      () => repository.create(
        catId,
        MedicalRecordDraft(visitAt: DateTime(2026, 12, 3), title: '  '),
      ),
      throwsArgumentError,
    );
  });
}
