import 'package:cat_diary/app/routes.dart';
import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/app/theme/app_spacing.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/cats/domain/cat.dart';
import 'package:cat_diary/features/cats/presentation/cat_switcher.dart';
import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/cats/presentation/widgets/cat_avatar.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.catColors;
    final catAsync = ref.watch(primaryCatProvider);
    final cat = catAsync.value;

    final catalogItems = <_MenuEntry>[
      _MenuEntry(
        emoji: '🐈',
        title: '猫咪管理',
        subtitle: '当前 ${cat?.name ?? '我的猫咪'} · 切换或添加',
        onTap: () => showCatSwitcherSheet(context),
      ),
      _MenuEntry(
        emoji: '🐱',
        title: '猫咪资料',
        subtitle: cat == null ? '名字、生日、品种与绝育情况' : '编辑 ${cat.name} 的档案',
        onTap: () => context.pushNamed(AppRouteNames.catProfile),
      ),
      _MenuEntry(
        emoji: '🍚',
        title: '食物档案',
        subtitle: '猫粮、罐头与零食库',
        onTap: () => context.pushNamed(AppRouteNames.foodCatalog),
      ),
      _MenuEntry(
        emoji: '💊',
        title: '药品档案',
        subtitle: '常用药、剂量与用法',
        onTap: () => context.pushNamed(AppRouteNames.medicationCatalog),
      ),
      _MenuEntry(
        emoji: '🏥',
        title: '病历',
        subtitle: '就诊、诊断与复诊记录',
        onTap: () => context.pushNamed(AppRouteNames.medicalRecords),
      ),
    ];

    final dataItems = <_MenuEntry>[
      _MenuEntry(
        emoji: '⏰',
        title: '提醒设置',
        subtitle: '喂食、饮水与用药提醒',
        onTap: () => context.pushNamed(AppRouteNames.reminders),
      ),
      _MenuEntry(
        emoji: '🗂️',
        title: '数据与备份',
        subtitle: 'JSON / CSV 导出与 ZIP 备份',
        onTap: () => context.pushNamed(AppRouteNames.backup),
      ),
      _MenuEntry(
        emoji: '🐾',
        title: '关于猫咪日记',
        subtitle: 'v1.0.0 · 本地优先',
        onTap: () => context.pushNamed(AppRouteNames.about),
      ),
    ];

    return SafeArea(
      bottom: false,
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.page,
          18,
          AppSpacing.page,
          AppSpacing.bottomInset,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            const AppPageHeader(title: '我的', subtitle: '猫咪档案与数据管理'),
            _ProfileCard(
              cat: cat,
              hasError: catAsync.hasError,
              onRetry: () => ref.invalidate(primaryCatProvider),
              onEdit: () => context.pushNamed(AppRouteNames.catProfile),
            ),
            const SizedBox(height: 22),
            const AppSectionHeader(title: '档案管理'),
            _MenuCard(items: catalogItems),
            const SizedBox(height: 20),
            const AppSectionHeader(title: '数据与设置'),
            _MenuCard(items: dataItems),
            const SizedBox(height: 18),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.lock_outline_rounded, size: 14, color: colors.muted),
                const SizedBox(width: 5),
                Text(
                  '所有记录只保存在本机 · 无需账号与网络',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontSize: 10.5),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileCard extends StatelessWidget {
  const _ProfileCard({
    required this.cat,
    required this.hasError,
    required this.onRetry,
    required this.onEdit,
  });

  final Cat? cat;
  final bool hasError;
  final VoidCallback onRetry;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return ClipRRect(
      borderRadius: BorderRadius.circular(22),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: <Color>[
                    colors.wash(colors.peach, opacity: 0.7),
                    colors.wash(colors.yellow, opacity: 0.5),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            right: -34,
            top: -34,
            child: Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.surface.withValues(alpha: 0.18),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 14, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: <Widget>[
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: colors.surface.withValues(alpha: 0.9),
                    shape: BoxShape.circle,
                  ),
                  child: CatAvatar(
                    avatarPath: cat?.avatarPath,
                    size: 86,
                    background: colors.surface.withValues(alpha: 0.72),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        cat?.name ?? (hasError ? '档案读取失败' : '我的猫咪'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        hasError
                            ? '数据库暂时没有响应，请重新加载。'
                            : cat == null
                            ? '正在读取档案…'
                            : cat!.breed?.isNotEmpty == true
                            ? '${cat!.breed} · 猫咪档案'
                            : '我的小可爱 · 猫咪档案',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 11.5,
                          color: colors.ink.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: <Widget>[
                          if (hasError)
                            AppPill(
                              label: '加载失败',
                              icon: Icons.refresh_rounded,
                              background: colors.surface.withValues(alpha: 0.7),
                            )
                          else ...<Widget>[
                            AppPill(
                              label: cat?.breed?.isNotEmpty == true
                                  ? cat!.breed!
                                  : '品种待填写',
                              icon: Icons.badge_outlined,
                              background: colors.surface.withValues(alpha: 0.7),
                            ),
                            AppPill(
                              label: cat?.birthday == null
                                  ? '生日待填写'
                                  : '生日 ${AppDates.monthDayLabel(cat!.birthday!)}',
                              icon: Icons.cake_outlined,
                              background: colors.surface.withValues(alpha: 0.7),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 4),
                      TextButton.icon(
                        onPressed: hasError ? onRetry : onEdit,
                        icon: Icon(
                          hasError
                              ? Icons.refresh_rounded
                              : Icons.edit_outlined,
                          size: 16,
                        ),
                        label: Text(hasError ? '重新加载' : '编辑档案'),
                        style: TextButton.styleFrom(
                          foregroundColor: colors.primaryStrong,
                          textStyle: textTheme.labelMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 6,
                          ),
                          minimumSize: const Size(0, 36),
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MenuCard extends StatelessWidget {
  const _MenuCard({required this.items});

  final List<_MenuEntry> items;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsets.zero,
      child: Column(
        children: <Widget>[
          for (var index = 0; index < items.length; index++) ...<Widget>[
            _MenuRow(entry: items[index]),
            if (index != items.length - 1)
              const Divider(height: 1, indent: 62, endIndent: 14),
          ],
        ],
      ),
    );
  }
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({required this.entry});

  final _MenuEntry entry;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: entry.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: <Widget>[
            AppIconBadge(
              emoji: entry.emoji,
              size: 36,
              background: colors.wash(colors.sand, opacity: 0.45),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(entry.title, style: textTheme.titleSmall),
                  const SizedBox(height: 2),
                  Text(
                    entry.subtitle,
                    style: textTheme.bodySmall?.copyWith(fontSize: 11),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 19, color: colors.muted),
          ],
        ),
      ),
    );
  }
}

class _MenuEntry {
  const _MenuEntry({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String emoji;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
}
