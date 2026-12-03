import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/shared/widgets/app_card.dart';
import 'package:cat_diary/shared/widgets/app_icon_badge.dart';
import 'package:material_ui/material_ui.dart';

/// 二级功能的统一占位页：先把导航、返回栈和视觉层级跑通。
class FeaturePlaceholderPage extends StatelessWidget {
  const FeaturePlaceholderPage({
    super.key,
    required this.title,
    required this.emoji,
    required this.description,
    this.capabilities = const <String>[],
  });

  final String title;
  final String emoji;
  final String description;
  final List<String> capabilities;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 120),
        children: <Widget>[
          Center(
            child: AppIconBadge(
              emoji: emoji,
              size: 84,
              background: colors.wash(colors.peach, opacity: 0.5),
              borderRadius: 28,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            textAlign: TextAlign.center,
            style: textTheme.headlineMedium,
          ),
          const SizedBox(height: 8),
          Text(
            description,
            textAlign: TextAlign.center,
            style: textTheme.bodySmall?.copyWith(fontSize: 13, height: 1.6),
          ),
          if (capabilities.isNotEmpty) ...<Widget>[
            const SizedBox(height: 22),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('计划支持', style: textTheme.titleMedium),
                  const SizedBox(height: 12),
                  for (final capability in capabilities)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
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
          ],
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Icon(Icons.info_outline_rounded, size: 16, color: colors.muted),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  '当前为工程骨架，功能会按迭代计划逐步接入。',
                  style: textTheme.bodySmall?.copyWith(fontSize: 11.5),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
