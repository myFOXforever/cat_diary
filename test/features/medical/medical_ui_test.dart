import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/app/router.dart';
import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/medical/data/nearby_hospital_service.dart';
import 'package:cat_diary/features/medical/domain/nearby_hospital.dart';
import 'package:cat_diary/features/medical/presentation/providers/medical_providers.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../helpers/test_database.dart';

void main() {
  testWidgets('病历可以定位选择附近医院并保存', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = await createTestDatabase();
    appRouter.go(AppRoutes.home);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          nearbyHospitalServiceProvider.overrideWithValue(
            const _FakeNearbyHospitalService(),
          ),
        ],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final nav = find.byType(AppBottomNav);
    await tester.tap(find.descendant(of: nav, matching: find.text('我的')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.tap(find.text('病历'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    await tester.tap(find.byTooltip('新增病历'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    await tester.enterText(
      find.descendant(
        of: find.byKey(const Key('medical-title-field')),
        matching: find.byType(TextField),
      ),
      '体检',
    );

    final nearbyButton = find.byKey(
      const Key('medical-nearby-hospital-button'),
    );
    await tester.tap(nearbyButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('附近的宠物医院'), findsOneWidget);
    expect(find.text('安心宠物医院'), findsOneWidget);
    expect(find.text('康康动物医院'), findsOneWidget);

    await tester.tap(find.text('安心宠物医院'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    final clinicField = tester.widget<TextField>(
      find.descendant(
        of: find.byKey(const Key('medical-clinic-field')),
        matching: find.byType(TextField),
      ),
    );
    expect(clinicField.controller!.text, '安心宠物医院');

    final saveButton = find.byKey(const Key('medical-save-button'));
    await tester.ensureVisible(saveButton);
    await tester.pump();
    await tester.tap(saveButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('病历已保存'), findsOneWidget);

    final rows = await database.select(database.medicalRecords).get();
    expect(rows, hasLength(1));
    expect(rows.single.clinic, '安心宠物医院');

    await tester.pump(const Duration(seconds: 5));
    appRouter.go(AppRoutes.home);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}

class _FakeNearbyHospitalService implements NearbyHospitalService {
  const _FakeNearbyHospitalService();

  @override
  Future<NearbyHospitalSearchResult> findNearby({
    int radiusMeters = 5000,
  }) async {
    return const NearbyHospitalSearchResult(
      hospitals: <NearbyHospital>[
        NearbyHospital(name: '安心宠物医院', address: '测试路 1 号', distanceMeters: 850),
        NearbyHospital(name: '康康动物医院', distanceMeters: 2300),
      ],
    );
  }
}
