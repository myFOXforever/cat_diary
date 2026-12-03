# Flutter 实施方案

## 1. 技术选型
- Flutter stable + Dart
- 状态管理：Riverpod
- 路由：go_router
- 本地数据库：Drift（SQLite，推荐）或 sqflite。推荐 Drift，支持类型安全、迁移和复杂查询。
- 图片：image_picker + path_provider；图片复制到应用私有目录，数据库保存相对路径。
- 图表：fl_chart
- 本地提醒：flutter_local_notifications
- 导出：csv / excel（按插件维护情况选型）；PDF 可用 pdf + printing
- 备份：archive（ZIP）+ JSON 元数据 + SQLite 数据库 + media 文件夹
- 日期：intl

## 2. 项目目录
lib/
  app/
    app.dart
    router.dart
    theme/
      app_colors.dart
      app_theme.dart
  core/
    database/
      app_database.dart
      tables/
      daos/
      migrations/
    media/
      media_storage.dart
      image_service.dart
    backup/
      backup_service.dart
    utils/
  features/
    cats/
      data/ domain/ presentation/
    dashboard/
      presentation/
    feeding/
      data/ domain/ presentation/
    water/
    litter/
    weight/
    medication/
    mood/
    environment/
    records/
    trends/
    reminders/
    settings/
  shared/
    widgets/
    models/

## 3. 页面与交互
底部四个一级入口：
1. 首页：日期切换、今日摘要、快捷记录、时间轴。
2. 记录：日期筛选、类型筛选、记录详情、编辑/删除。
3. 趋势：体重、饮食、饮水、排泄趋势；只对真实数据绘图，不用假数据填充。
4. 我的：猫咪档案、食物库、药品库、提醒、导入导出、备份恢复。

快捷记录表单采用底部弹层或独立页面。所有记录表单统一包含 recordedAt、note、附件入口。字段按类型展示。
排泄记录支持多张照片；图片先复制到应用目录，再写入附件表。保存业务记录和附件关联应在 repository 中尽量保证一致性。

## 4. 核心领域模型
- Cat
- FoodCatalogItem
- FeedingRecord
- WaterRecord
- LitterRecord
- WeightRecord
- Medication / MedicationRecord
- MoodRecord
- EnvironmentRecord
- MediaAttachment
- DailyNote
- Reminder

所有业务记录必须有 catId。第一版默认创建一只猫，UI 暂时只显示当前猫；数据模型始终保留 catId，后续增加多猫切换器即可。

## 5. 关键业务规则
- 喂食：offeredGrams、leftoverGrams、consumedGrams 分开；consumedKnown=false 时 consumedGrams=null。
- 饮水：direct water 与 wet-food water 分开，不将湿粮水分自动混入主动饮水总量。
- 缺测：NULL 表示未记录/未知；0 表示确实测量为零。
- 单位：质量 g、体重 kg、液体 ml、温度 °C、湿度 %。
- 时间：存 epoch milliseconds；日统计按设备时区当天 00:00 至次日 00:00 查询。
- 图片：不把大图片 blob 存入 SQLite；保存相对路径和元数据。
- 删除：Repository 使用事务删除记录及其 media_attachments，再清理文件；文件删除失败要留下待清理任务或日志。
- 备份：ZIP 包含 manifest.json、database.sqlite、media/；恢复前校验版本、文件完整性和空间。
- 多猫：猫咪软删除/归档优先，历史记录保留；彻底删除需二次确认并级联清理。

## 6. 统计查询建议
- 今日猫粮投放总量：SUM(offered_g)，仅统计 food_type=DRY_FOOD。
- 今日实际摄入量：仅 SUM(consumed_g) where consumed_known=1；同时显示“已知摄入量”，不能把未知记录算成 0。
- 今日主动饮水量：SUM(amount_ml) where source='DIRECT' AND measured=1。
- 今日排尿/排便次数：分别 COUNT(*)，允许用户将一次事件录成一条。
- 最近体重：按 recorded_at 倒序取第一条。
- 每日趋势：按本地日期分组；没有记录的日期可显示空值，不要擅自补 0。

## 7. 迭代计划
### Sprint 0：工程与视觉基础
建立 Flutter 工程、主题色、字体、导航、通用卡片/按钮/表单组件；用原型校对页面。
### Sprint 1：数据库与猫咪档案
接入 Drift，创建默认猫咪、档案编辑、数据库迁移和 Repository。
### Sprint 2：核心记录
完成饮食、饮水、排泄、体重 CRUD；首页摘要和时间轴联动。
### Sprint 3：图片与其余记录
完成图片选择/压缩/本地存储、用药、精神状态、环境记录。
### Sprint 4：趋势与检索
日期筛选、类型筛选、体重曲 线、饮食/饮水/排泄统计。
### Sprint 5：提醒与备份
本地通知、JSON/CSV 导出、ZIP 全量备份恢复、异常处理。
### Sprint 6：测试与发布
测试数据库升级、图片恢复、时区跨日、空值/0 区分、低存储空间、删除附件、Android 版本兼容。

## 8. 第一版验收标准
- 无网络、无账号也能完整使用。
- 每种记录均可新增、查看、编辑、删除。
- 图片重启 APP 后仍可打开。
- 首页汇总与记录列表一致。
- 未知值不会被统计成 0。
- 备份后卸载重装仍可恢复记录和图片。
- 支持后续增加第二只猫，不需要重构记录表。
