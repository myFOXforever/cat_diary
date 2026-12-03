import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:material_ui/material_ui.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    const capabilities = <String>[
      '8 类日常记录与图片附件',
      '食物与药品档案，记录时快速引用',
      '病历、独立照片记录与多猫切换',
      '猫咪档案、首页摘要与真实趋势图',
      '本地通知提醒',
      'JSON / CSV 导出与 ZIP 全量备份恢复',
      '无网络、无账号也能使用',
    ];

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(title: const Text('关于猫咪日记')),
      body: SafeArea(
        top: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
          children: <Widget>[
            Center(
              child: Container(
                width: 88,
                height: 88,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: colors.wash(colors.peach, opacity: 0.55),
                  borderRadius: BorderRadius.circular(28),
                ),
                child: const Text('🐾', style: TextStyle(fontSize: 44)),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              '猫咪日记',
              textAlign: TextAlign.center,
              style: textTheme.headlineMedium,
            ),
            const SizedBox(height: 4),
            Text(
              '把每天的小幸福，好好记下来。',
              textAlign: TextAlign.center,
              style: textTheme.bodySmall?.copyWith(fontSize: 12.5),
            ),
            const SizedBox(height: 22),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('版本 v1.0.0', style: textTheme.titleMedium),
                  const SizedBox(height: 12),
                  for (final capability in capabilities)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 9),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(top: 1),
                            child: Icon(
                              Icons.check_circle_rounded,
                              size: 17,
                              color: colors.primaryStrong,
                            ),
                          ),
                          const SizedBox(width: 9),
                          Expanded(
                            child: Text(
                              capability,
                              style: textTheme.bodySmall?.copyWith(
                                fontSize: 12.5,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(Icons.lock_outline_rounded, size: 16, color: colors.muted),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '所有记录只保存在本机。备份文件请自行保存到安全位置。',
                    style: textTheme.bodySmall?.copyWith(fontSize: 11.5),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
