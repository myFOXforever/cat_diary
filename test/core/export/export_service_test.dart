import 'dart:convert';
import 'dart:io';

import 'package:cat_diary/core/database/app_database.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/core/export/export_service.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/features/weight/data/drift_weight_repository.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase database;
  late Directory outputRoot;
  late ExportService service;

  setUp(() async {
    database = AppDatabase.forTesting(NativeDatabase.memory());
    outputRoot = await Directory.systemTemp.createTemp('cat_diary_export_');
    service = ExportService(database, rootLoader: () async => outputRoot);
    final catId = (await DriftCatRepository(
      CatDao(database),
    ).ensureDefaultCat()).id;
    await DriftWeightRepository(WeightDao(database)).create(
      catId,
      WeightDraft(
        weightKg: 4.2,
        recordedAt: DateTime(2026, 12, 3, 9),
        note: '导出测试',
      ),
    );
  });

  tearDown(() async {
    await database.close();
    await outputRoot.delete(recursive: true);
  });

  test('JSON 导出包含表结构与真实记录', () async {
    final file = await service.exportJson();
    expect(await file.exists(), isTrue);

    final decoded =
        jsonDecode(await file.readAsString()) as Map<String, dynamic>;
    expect(decoded['format'], 'cat_diary_export');
    expect(decoded['schemaVersion'], database.schemaVersion);
    final tables = decoded['tables'] as Map<String, dynamic>;
    expect(
      tables.keys,
      containsAll(<String>['cats', 'weight_records', 'reminders']),
    );
    final weights = tables['weight_records'] as List<dynamic>;
    expect(weights, hasLength(1));
    expect((weights.single as Map<String, dynamic>)['weight_kg'], 4.2);
    expect((weights.single as Map<String, dynamic>)['note'], '导出测试');
  });

  test('CSV 导出按数据表生成文件', () async {
    final files = await service.exportCsv();
    expect(files, hasLength(13));
    final weightFile = files.firstWhere(
      (file) => file.path.endsWith('weight_records.csv'),
    );
    final content = await weightFile.readAsString();
    expect(content, contains('weight_kg'));
    expect(content, contains('4.2'));
    expect(content, contains('导出测试'));
  });
}
