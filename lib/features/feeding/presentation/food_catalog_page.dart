import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_item.dart';
import 'package:cat_diary/features/feeding/presentation/providers/food_catalog_providers.dart';
import 'package:cat_diary/features/feeding/presentation/widgets/food_catalog_form_sheet.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class FoodCatalogPage extends ConsumerWidget {
  const FoodCatalogPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catId = ref.watch(primaryCatProvider).value?.id;
    final items = ref.watch(foodCatalogItemsProvider);

    Future<void> openForm({FoodCatalogItem? item}) async {
      if (catId == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('还没有猫咪档案')));
        return;
      }
      await showFoodCatalogFormSheet(context, catId: catId, item: item);
    }

    return Scaffold(
      backgroundColor: context.catColors.background,
      appBar: AppBar(
        title: const Text('食物档案'),
        actions: <Widget>[
          IconButton(
            onPressed: () => openForm(),
            tooltip: '新增食物',
            icon: const Icon(Icons.add_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        top: false,
        child: items.when(
          data: (list) {
            if (list.isEmpty) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
                child: AppCard(
                  child: AppEmptyState(
                    emoji: '🍚',
                    title: '还没有食物档案',
                    message: '把常吃的猫粮、罐头和零食存进来，记录时可以直接选择。',
                    action: AppButton(
                      label: '新增食物',
                      icon: Icons.add_rounded,
                      onPressed: () => openForm(),
                    ),
                  ),
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
              itemCount: list.length + 1,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                if (index == list.length) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      '删除食物档案不会删除历史喂食记录，记录中的名称和品牌快照会保留。',
                      textAlign: TextAlign.center,
                      style: Theme.of(
                        context,
                      ).textTheme.bodySmall?.copyWith(fontSize: 10.5),
                    ),
                  );
                }
                final item = list[index];
                return _FoodCatalogTile(
                  item: item,
                  onTap: () => openForm(item: item),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => const Center(
            child: AppEmptyState(
              emoji: '🌧️',
              title: '食物档案加载失败',
              message: '请稍后再试。',
            ),
          ),
        ),
      ),
    );
  }
}

class _FoodCatalogTile extends StatelessWidget {
  const _FoodCatalogTile({required this.item, required this.onTap});

  final FoodCatalogItem item;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final details = <String>[
      item.foodType.label,
      if (item.brand?.isNotEmpty == true) item.brand!,
      if (item.flavor?.isNotEmpty == true) item.flavor!,
      if (item.packageSizeG != null) _formatPackageSize(item.packageSizeG!),
    ].join(' · ');

    return AppCard(
      onTap: onTap,
      child: Row(
        children: <Widget>[
          AppIconBadge(
            emoji: item.foodType.emoji,
            size: 38,
            background: colors.wash(colors.sand, opacity: 0.45),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(item.name, style: textTheme.titleSmall),
                const SizedBox(height: 3),
                Text(
                  details,
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
                if (item.memo?.isNotEmpty == true) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    item.memo!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                  ),
                ],
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, size: 19, color: colors.muted),
        ],
      ),
    );
  }
}

extension on FoodType {
  String get emoji => switch (this) {
    FoodType.dryFood => '🍚',
    FoodType.treat => '🍗',
    FoodType.can => '🥫',
    FoodType.pouch => '🥡',
    FoodType.freezeDried => '🍖',
    FoodType.other => '🍽️',
  };
}

String _formatPackageSize(double grams) {
  if (grams >= 1000) {
    return '${formatRecordNumber(grams / 1000, digits: 4)} kg';
  }
  return '${formatRecordNumber(grams, digits: 3)} g';
}
