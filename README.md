# 猫咪日记 Cat Diary

本地优先的猫咪日常记录 Flutter 应用。无账号、无网络也能完整使用；记录、图片和备份都留在设备本地。

> 当前进度：**Sprint 5 — 提醒与备份**。本地提醒、JSON/CSV 导出、ZIP 全量备份恢复均已接入；项目功能迭代完成，进入发布前测试阶段。

## 已完成

- Flutter stable + Dart 工程，依赖按技术选型预置（Drift、Riverpod、go_router、fl_chart、本地通知、CSV/PDF、archive 等）。
- **Drift v1 数据库**：13 张业务表、8 个时间/附件索引、外键与 CHECK 约束，对齐 `design/schema.sql`。
- **默认猫咪与档案编辑**：首次启动自动创建“小橘”，支持名字、生日、性别、品种、绝育情况和备注的编辑与本地持久化。
- **数据层分层**：CatDao → DriftCatRepository → 领域模型 `Cat`；Riverpod `primaryCatProvider` 驱动档案页实时刷新。
- **迁移框架**：`schemaVersion = 1`、`onUpgrade` 步骤注册表、外键 PRAGMA 与迁移说明文档。
- **核心记录 CRUD**：饮食（投放/剩余/摄入未知规则）、饮水（测量与来源）、排泄（类型/量/形态/异常标记）、体重，均提供新增、编辑、删除。
- **首页联动**：四类记录的今日摘要、按本地日期的时间轴；最新体重按所选日期截止查询。
- **记录页**：单日/近7天/近30天/全部日期范围，7 类记录筛选，跨日时间轴，点击编辑/删除；未记录与 0 严格区分。
- **趋势页**：体重真实曲线（fl_chart）、每日干粮投放量柱状图、主动饮水柱状图、排尿/排便/异常统计；支持近7天/30天/90天/全部。
- **检索**：所有记录按本地日期边界查询，缺失日期不补 0，图表只绘制真实数据点。
- **本地提醒**：提醒 CRUD、每周重复、通知权限申请、启动时重排与开机接收器；通知由系统本地调度，无需联网。
- **导出**：JSON 单文件导出；CSV 按数据表拆分并通过系统分享面板保存/发送。
- **ZIP 备份恢复**：manifest + SQLite 数据库 + media 文件夹；恢复前校验 zip 结构、格式版本和 schema 版本，恢复后做外键完整性检查。
- **图片附件**：相册多选、平台压缩（最长边 1600、质量 82）、复制到应用私有目录；数据库只存相对路径，每个记录最多 9 张，编辑时可增删。
- **用药/精神状态/环境**：完整 CRUD、时间轴联动；用药状态、食欲/活动量/异常表现、温湿度与来源均已建模。
- **食物/药品档案**：完整 CRUD；饮食和用药表单可直接从档案选择，记录保存关联 ID 与名称快照，档案修改或删除不影响历史记录。
- 已适配 Flutter 3.50 的 `material_ui` / `cupertino_ui` 新包结构，`flutter analyze` 零问题。
- Android Gradle 工程：Kotlin DSL、Manifest 权限、通知 Receiver、深浅色启动主题、自定义爪印启动图标。
- 设计系统：奶油白 + 蜜桃粉主题，浅色/深色两套 `ThemeExtension` 设计令牌。
- 四栏底部导航：首页、记录、趋势、我的；go_router `StatefulShellRoute` 保留各 Tab 状态。
- 页面：首页真实摘要/日期切换/快捷记录/时间轴、记录筛选、趋势空状态、猫咪档案与设置入口。
- 通用组件：卡片、按钮、状态卡、快捷入口、日期切换、筛选 Chip、空状态、底部弹层、表单输入、占位页。
- Riverpod 共享状态：选中日期、记录类型筛选、趋势时间范围。
- 二级路由与返回栈：猫咪资料、食物档案、药品档案、提醒、数据与备份、关于。

## 环境要求

- Flutter stable（Dart `^3.10.0`，当前验证版本 3.50.1 / Dart 3.14）
- Android Studio + Android SDK 37（`compileSdk = 37`）；JDK 17 或更高（AGP 9.3.1 / Gradle 9.5.0）
- NDK 28.2.13676358（Flutter 3.50 默认版本）
- Windows / macOS 均可，当前仓库只生成了 Android 平台目录

> 本机状态：Flutter 3.50.1 位于 `D:\Dev\Tool\flutter`；Android SDK 37、NDK 28.2 已就绪。`flutter analyze`、`flutter test`、debug APK 构建均通过，APK 已安装到模拟器并成功启动。
>
> 依赖通过 `pub.flutter-io.cn` 镜像解析，`pubspec.lock` 中的 hosted URL 也指向该镜像。

## 国内镜像

- Gradle 发行包：`android/gradle/wrapper/gradle-wrapper.properties` 指向腾讯云 `gradle-9.5.0-all.zip`。
- Maven 依赖：`android/settings.gradle.kts` 与 `android/build.gradle.kts` 优先使用腾讯云 `maven-public`，未命中时回退 `google()`、`mavenCentral()`、`gradlePluginPortal()`。
- Pub / Flutter 引擎：可把下面两个环境变量加入用户环境，后续新增依赖或升级引擎时也会走国内镜像：

```bat
setx PUB_HOSTED_URL https://pub.flutter-io.cn
setx FLUTTER_STORAGE_BASE_URL https://storage.flutter-io.cn
```

如需恢复官方源：把 wrapper 的 `distributionUrl` 改回 `https://services.gradle.org/distributions/gradle-9.5.0-all.zip`，删除 Maven 镜像行，并删除 `pubspec.lock` 后重新 `flutter pub get`。

## 首次运行

```bat
flutter --version
flutter doctor -v
flutter pub get
flutter analyze
flutter test
flutter run
```

如果 `flutter` 不在 PATH 中，先执行 `set PATH=D:\Dev\Tool\flutter\bin;%PATH%` 或把该目录加入用户环境变量。`android/local.properties` 属于本机文件，已加入 `.gitignore`，不要提交。

如果 Flutter 报 `flutter.sdk not set in local.properties`，在项目根目录执行一次 `flutter pub get`，或手动创建：

```properties
sdk.dir=C:\\Users\\<you>\\AppData\\Local\\Android\\Sdk
flutter.sdk=C:\\path\\to\\flutter
```

### Android 构建注意事项

- `flutter_local_notifications` 23 要求 `compileSdk = 37`，已显式设置。
- Flutter 3.50 会强制使用 NDK 28.2.13676358。若新版 `sdkmanager` 无法安装，可用 Android Studio 的 SDK Manager，或下载 `android-ndk-r28c-windows.zip` 解压到 `$ANDROID_SDK/ndk/28.2.13676358`。
- Windows 上 Kotlin 增量缓存偶发文件锁，`android/gradle.properties` 已设置 `kotlin.incremental=false`；如果不需要该规避可删除。

## 目录

```text
lib/
  app/
    app.dart              # MaterialApp + 本地化
    app_shell.dart        # 底部导航 + 全局 FAB
    router.dart           # go_router 路由表
    routes.dart           # 路径与路由名常量
    theme/                # 颜色令牌、ThemeData、间距
  core/
    database/             # Drift v1：表、DAO、迁移、数据库 Provider
    media/                # 图片复制与私有目录存储（Sprint 3）
    backup/               # ZIP + JSON + SQLite 备份（Sprint 5）
    utils/app_dates.dart  # 日期展示与本地日期 key
  features/
    dashboard/            # 首页
    records/              # 全部记录
    trends/               # 趋势
    settings/             # 我的 / 设置
    cats/                 # 领域模型、Drift Repository、档案编辑页
    feeding/ water/ litter/ weight/ medication/ mood/
    environment/ reminders/  # 按 data/domain/presentation 预留
  shared/
    models/               # RecordType 等跨模块模型
    providers/            # Riverpod 共享 UI 状态
    widgets/              # 通用组件（barrel: widgets.dart）
```

## 设计口径

- 主色：奶油白 `#FFF9F3`、蜜桃粉 `#FFB59F`、浅橘 `#F5A66F`。
- 正文 `#51443D`，辅助文字 `#A49489`，卡片圆角 16–23px。
- **未记录 ≠ 0**：摘要卡使用“待记录”，趋势空状态不补假数据。
- 喂食的投放量、剩余量、实际摄入量分开；未知摄入量保持 `null`。
- 主动饮水只统计“已测量”的 `DIRECT` 来源；湿粮摄水单独记录，不重复相加。
- 没有排泄记录时次数显示“待记录”；有记录后 0 次才显示 0。
- 最近体重取截止到所选日期当天结束的最近一次称重。
- 趋势页统计只使用区间内真实记录：未称量、未测量和未知值不会按 0 参与图表。
- 图片保存到应用私有目录，数据库只存相对路径；删除记录或附件时同步清理文件。
- 提醒采用本地 inexact 调度，系统省电策略可能造成几分钟偏差；重启后由通知插件恢复。
- 附件表使用多态 ownerType + ownerId，当前覆盖 7 类记录；删除业务记录后按 owner 清理附件。
- 时间戳存 UTC epoch milliseconds，日统计按设备本地日期边界。
- 多猫：所有业务记录保留 `catId`，当前 UI 默认单猫。

## 数据库说明

- schema **v1**，基线脚本：[design/schema.sql](design/schema.sql)。
- 默认猫咪在 `main()` 首帧前创建；重复启动不会重复创建。
- 时间戳存 UTC epoch milliseconds，生日存本地日期 `YYYY-MM-DD`。
- 猫咪删除/归档策略：Repository 提供软归档；外键级联用于彻底删除时清理附属数据。
- 新增 schema 版本时按 [migrations/README.md](lib/core/database/migrations/README.md) 补充 `runMigrations` 步骤。

## 下一步（Sprint 6 — 测试与发布）

1. 补数据库升级、时区跨日、未知值与 0、备份恢复后的图片访问等验收测试。
2. 低存储空间、附件删除失败与通知权限拒绝等异常场景验证。
3. 正式签名、应用图标/启动页完善、Android 版本兼容检查。
4. 独立照片记录、多宠物切换与病历管理作为后续增强。

## 验证

已执行并通过：

```bash
flutter pub get
flutter analyze              # No issues found
flutter test                 # 44 个测试通过（数据库/档案/记录/图片/趋势/提醒/导出/备份恢复/食物药品档案/布局）
flutter build apk --debug    # build/app/outputs/flutter-apk/app-debug.apk
```

Debug APK 已安装到 Android 模拟器并成功启动；已验证记录 CRUD、趋势、图片附件、提醒权限与系统闹钟调度、ZIP 备份生成与分享。备份恢复、食物档案和药品档案由自动化测试覆盖。

数据库升级、图片恢复、时区跨日、空值与 0 的区分、删除附件、低存储空间需要按验收标准补集成测试。

### 后续迭代更新目标

接入自动喂食器和自动饮水器
选择时间范围生成对应记录的PPt，方便就医
食物档案方面支持扫描录入
增加病历
增加多只宠物管理

