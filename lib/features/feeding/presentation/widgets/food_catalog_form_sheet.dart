import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_item.dart';
import 'package:cat_diary/features/feeding/presentation/providers/food_catalog_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showFoodCatalogFormSheet(
  BuildContext context, {
  required int catId,
  FoodCatalogItem? item,
}) {
  return showAppBottomSheet<void>(
    context,
    builder: (_) => FoodCatalogFormSheet(catId: catId, item: item),
  );
}

class FoodCatalogFormSheet extends ConsumerStatefulWidget {
  const FoodCatalogFormSheet({super.key, required this.catId, this.item});

  final int catId;
  final FoodCatalogItem? item;

  @override
  ConsumerState<FoodCatalogFormSheet> createState() =>
      _FoodCatalogFormSheetState();
}

class _FoodCatalogFormSheetState extends ConsumerState<FoodCatalogFormSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _brandController;
  late final TextEditingController _flavorController;
  late final TextEditingController _packageController;
  late final TextEditingController _memoController;

  late FoodType _foodType;
  late bool _packageInKg;
  bool _saving = false;

  bool get _isEditing => widget.item != null;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _foodType = item?.foodType ?? FoodType.dryFood;
    final packageSizeG = item?.packageSizeG;
    _packageInKg = packageSizeG != null && packageSizeG >= 1000;
    _nameController = TextEditingController(text: item?.name ?? '');
    _brandController = TextEditingController(text: item?.brand ?? '');
    _flavorController = TextEditingController(text: item?.flavor ?? '');
    _packageController = TextEditingController(
      text: packageSizeG == null
          ? ''
          : formatRecordNumber(
              _packageInKg ? packageSizeG / 1000 : packageSizeG,
              digits: _packageInKg ? 4 : 3,
            ),
    );
    _memoController = TextEditingController(text: item?.memo ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _brandController.dispose();
    _flavorController.dispose();
    _packageController.dispose();
    _memoController.dispose();
    super.dispose();
  }

  void _setPackageUnit(bool inKg) {
    if (_packageInKg == inKg) {
      return;
    }
    final current = parseRecordNumber(_packageController.text);
    final grams = current == null
        ? null
        : _packageInKg
        ? current * 1000
        : current;
    setState(() {
      _packageInKg = inKg;
      if (grams != null) {
        _packageController.text = formatRecordNumber(
          inKg ? grams / 1000 : grams,
          digits: inKg ? 4 : 3,
        );
      }
    });
  }

  Future<void> _save() async {
    if (_saving || _formKey.currentState?.validate() != true) {
      return;
    }
    final packageValue = parseRecordNumber(_packageController.text);
    final packageSizeG = packageValue == null
        ? null
        : _packageInKg
        ? packageValue * 1000
        : packageValue;
    final draft = FoodCatalogDraft(
      foodType: _foodType,
      name: _nameController.text,
      brand: _brandController.text,
      flavor: _flavorController.text,
      packageSizeG: packageSizeG,
      memo: _memoController.text,
    );

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final repository = ref.read(foodCatalogRepositoryProvider);
      if (widget.item == null) {
        await repository.create(widget.catId, draft);
      } else {
        await repository.update(widget.item!.id, draft);
      }
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(const SnackBar(content: Text('食物档案已保存')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('保存失败，请稍后再试')));
    }
  }

  Future<void> _delete() async {
    final item = widget.item;
    if (item == null) {
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('删除食物档案？'),
        content: const Text('历史喂食记录会保留名称和品牌快照，不会受影响。'),
        actions: <Widget>[
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('取消'),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            child: const Text('删除'),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(foodCatalogRepositoryProvider).delete(item.id);
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(const SnackBar(content: Text('食物档案已删除')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('删除失败，请稍后再试')));
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      _isEditing ? '编辑食物' : '新增食物',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 3),
                    Text('记录时可直接选择，历史记录仍保存快照', style: textTheme.bodySmall),
                  ],
                ),
              ),
              IconButton(
                onPressed: () => Navigator.of(context).pop(),
                tooltip: '关闭',
                icon: const Icon(Icons.close_rounded, size: 20),
              ),
            ],
          ),
          const SizedBox(height: 14),
          AppChoiceField<FoodType>(
            label: '食物类型',
            value: _foodType,
            options: const <AppChoiceOption<FoodType>>[
              AppChoiceOption(label: '猫粮', value: FoodType.dryFood),
              AppChoiceOption(label: '猫条', value: FoodType.treat),
              AppChoiceOption(label: '罐头', value: FoodType.can),
              AppChoiceOption(label: '餐包', value: FoodType.pouch),
              AppChoiceOption(label: '冻干', value: FoodType.freezeDried),
              AppChoiceOption(label: '其他', value: FoodType.other),
            ],
            onChanged: (value) => setState(() => _foodType = value),
          ),
          const SizedBox(height: 16),
          AppTextField(
            key: const Key('food-catalog-name-field'),
            label: '名称',
            controller: _nameController,
            hint: '例如：日常主粮',
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return '请输入食物名称';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '品牌（选填）',
            controller: _brandController,
            hint: '例如：品牌名',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '口味（选填）',
            controller: _flavorController,
            hint: '例如：鸡肉味',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            key: const Key('food-catalog-package-field'),
            label: '包装规格（选填）',
            controller: _packageController,
            hint: _packageInKg ? '例如：1.5' : '例如：400',
            suffixText: _packageInKg ? 'kg' : 'g',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            textInputAction: TextInputAction.next,
            validator: validateOptionalNonNegative,
          ),
          const SizedBox(height: 8),
          Row(
            children: <Widget>[
              Text(
                '单位',
                style: textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(width: 10),
              AppChoiceChip(
                key: const ValueKey<String>('food-package-unit-g'),
                label: 'g',
                selected: !_packageInKg,
                onSelected: () => _setPackageUnit(false),
              ),
              const SizedBox(width: 8),
              AppChoiceChip(
                key: const ValueKey<String>('food-package-unit-kg'),
                label: 'kg',
                selected: _packageInKg,
                onSelected: () => _setPackageUnit(true),
              ),
            ],
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '备注（选填）',
            controller: _memoController,
            hint: '适口性、购买渠道……',
            maxLines: 2,
            textInputAction: TextInputAction.newline,
          ),
          const SizedBox(height: 20),
          AppButton(
            key: const Key('food-catalog-save-button'),
            label: _saving ? '保存中…' : '保存档案',
            icon: Icons.check_rounded,
            expand: true,
            onPressed: _saving ? null : _save,
          ),
          if (_isEditing) ...<Widget>[
            const SizedBox(height: 6),
            TextButton(
              onPressed: _saving ? null : _delete,
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.error,
              ),
              child: const Text('删除档案'),
            ),
          ],
        ],
      ),
    );
  }
}
