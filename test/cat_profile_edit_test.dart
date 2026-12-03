import 'dart:io';

import 'package:cat_diary/app/app.dart';
import 'package:cat_diary/app/router.dart';
import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/core/database/daos/cat_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/core/media/image_service.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/media/media_providers.dart';
import 'package:cat_diary/core/media/media_storage.dart';
import 'package:cat_diary/features/cats/data/drift_cat_repository.dart';
import 'package:cat_diary/shared/widgets/app_bottom_nav.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';

import 'helpers/test_database.dart';

void main() {
  testWidgets('可以编辑猫咪名字并持久化', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = await createTestDatabase();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [appDatabaseProvider.overrideWithValue(database)],
        child: const CatDiaryApp(),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    final nav = find.byType(AppBottomNav);
    await tester.tap(find.descendant(of: nav, matching: find.text('我的')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(find.text('小橘'), findsWidgets);

    final editButton = find.text('编辑档案');
    await tester.ensureVisible(editButton);
    await tester.tap(editButton);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    // 子页面为全屏表单，不显示全局底栏和悬浮按钮。
    expect(find.byType(AppBottomNav), findsNothing);
    expect(find.byTooltip('添加记录'), findsNothing);

    final nameField = find.descendant(
      of: find.byKey(const Key('cat-name-field')),
      matching: find.byType(TextField),
    );
    expect(nameField, findsOneWidget);
    await tester.enterText(nameField, '咪咪');
    await tester.pump();

    await tester.tap(find.byKey(const Key('cat-save-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('猫咪档案已保存'), findsOneWidget);
    expect(find.text('咪咪'), findsWidgets);
    expect(find.byType(AppBottomNav), findsOneWidget);

    final row = await database.select(database.cats).getSingle();
    expect(row.name, '咪咪');

    // 让 SnackBar 计时器结束后再卸载页面。
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });

  testWidgets('可以上传猫咪头像且不再显示清除生日', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = await createTestDatabase();
    final cat = (await database.select(database.cats).getSingle());
    await DriftCatRepository(CatDao(database)).updateProfile(
      catId: cat.id,
      name: cat.name,
      avatarPath: null,
      birthday: DateTime(2021, 5, 3),
      gender: null,
      breed: null,
      neutered: null,
      memo: null,
    );

    appRouter.go(AppRoutes.home);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appDatabaseProvider.overrideWithValue(database),
          mediaStorageProvider.overrideWithValue(_FakeMediaStorage()),
          imageServiceProvider.overrideWithValue(
            _FakeImageService(XFile('avatar.png')),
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

    await tester.tap(find.text('编辑档案'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('清除生日'), findsNothing);
    expect(find.text('上传头像'), findsOneWidget);

    await tester.tap(find.byKey(const Key('cat-avatar-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    await tester.tap(find.byKey(const Key('cat-save-button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('猫咪档案已保存'), findsOneWidget);

    final row = await database.select(database.cats).getSingle();
    expect(row.avatarPath, 'media/test/avatar.png');

    await tester.pump(const Duration(seconds: 5));
    appRouter.go(AppRoutes.home);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 1));
    await database.close();
  });
}

class _FakeImageService extends ImageService {
  _FakeImageService(this.file);

  final XFile file;

  @override
  Future<XFile?> pickCompressedImage() async => file;
}

class _FakeMediaStorage extends MediaStorage {
  _FakeMediaStorage() : super(rootLoader: () async => Directory.systemTemp);

  @override
  Future<StoredMedia> storeFile(File source, {String? mimeType}) async {
    return StoredMedia(
      relativePath: 'media/test/avatar.png',
      mimeType: mimeType ?? 'image/png',
      fileSizeBytes: 1,
    );
  }

  @override
  Future<File> resolveFile(String relativePath) async => File('avatar.png');

  @override
  Future<void> deleteRelative(String relativePath) async {}
}
