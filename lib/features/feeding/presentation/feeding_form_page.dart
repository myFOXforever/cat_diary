import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/feeding/domain/food_catalog_item.dart';
import 'package:cat_diary/features/feeding/presentation/providers/food_catalog_providers.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class FeedingFormPage extends ConsumerStatefulWidget {
  const FeedingFormPage({super.key, required this.initialDay, this.record});

  final DateTime initialDay;
  final FeedingRecord? record;

  @override
  ConsumerState<FeedingFormPage> createState() => _FeedingFormPageState();
}

class _FeedingFormPageState extends ConsumerState<FeedingFormPage>
    with RecordMediaFormMixin<FeedingFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _foodNameController;
  late final TextEditingController _brandController;
  late final TextEditingController _offeredController;
  late final TextEditingController _leftoverController;
  late final TextEditingController _noteController;

  late FoodType _foodType;
  int? _foodCatalogId;
  late DateTime _recordedAt;
  late bool _trackLeftover;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _foodType = record?.foodType ?? FoodType.dryFood;
    _foodCatalogId = record?.foodId;
    _recordedAt = record?.recordedAt ?? defaultRecordedAt(widget.initialDay);
    _trackLeftover = record?.consumedKnown ?? false;
    _foodNameController = TextEditingController(text: record?.foodName ?? '');
    _brandController = TextEditingController(text: record?.brand ?? '');
    _offeredController = TextEditingController(
      text: _numberText(record?.offeredG),
    );
    _leftoverController = TextEditingController(
      text: _numberText(record?.leftoverG),
    );
    _noteController = TextEditingController(text: record?.note ?? '');
    _offeredController.addListener(_refreshComputed);
    _leftoverController.addListener(_refreshComputed);

    initRecordMedia(
      ownerType: MediaOwnerType.feeding,
      ownerId: widget.record?.id,
    );
  }

  @override
  void dispose() {
    disposeRecordMedia();
    _offeredController.removeListener(_refreshComputed);
    _leftoverController.removeListener(_refreshComputed);
    _foodNameController.dispose();
    _brandController.dispose();
    _offeredController.dispose();
    _leftoverController.dispose();
    _noteController.dispose();
    super.dispose();
  }

  void _refreshComputed() {
    if (mounted) {
      setState(() {});
    }
  }

  double? get _computedConsumed {
    if (!_trackLeftover) {
      return null;
    }
    final offered = parseRecordNumber(_offeredController.text);
    final leftover = parseRecordNumber(_leftoverController.text);
    if (offered == null ||
        leftover == null ||
        offered < 0 ||
        leftover < 0 ||
        leftover > offered) {
      return null;
    }
    return offered - leftover;
  }

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (_saving || form == null || !form.validate()) {
      return;
    }

    final catId = ref.read(primaryCatIdProvider);
    if (catId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('还没有猫咪档案')));
      return;
    }

    final consumed = _computedConsumed;
    final draft = FeedingDraft(
      foodType: _foodType,
      foodId: _foodCatalogId,
      brand: _brandController.text,
      foodName: _foodNameController.text,
      offeredG: parseRecordNumber(_offeredController.text),
      leftoverG: _trackLeftover
          ? parseRecordNumber(_leftoverController.text)
          : null,
      consumedG: consumed,
      consumedKnown: consumed != null,
      recordedAt: _recordedAt,
      note: _noteController.text,
    );

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final repository = ref.read(feedingRepositoryProvider);
      final int recordId;
      if (widget.record == null) {
        recordId = await repository.create(catId, draft);
      } else {
        recordId = widget.record!.id;
        await repository.update(recordId, draft);
      }

      var mediaFailed = false;
      try {
        await applyRecordMedia(catId: catId, recordId: recordId);
      } on Object {
        mediaFailed = true;
      }

      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(
        SnackBar(content: Text(mediaFailed ? '饮食记录已保存，部分照片处理失败' : '饮食记录已保存')),
      );
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('保存失败，请稍后再试')));
    }
  }

  Future<void> _delete() async {
    final record = widget.record;
    if (record == null || _saving) {
      return;
    }
    final confirmed = await confirmDeleteRecord(context, typeLabel: '饮食');
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(feedingRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('饮食记录已删除')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('删除失败，请稍后再试')));
    }
  }

  Future<void> _pickFood(List<FoodCatalogItem> catalog) async {
    final selected = await showAppBottomSheet<FoodCatalogItem>(
      context,
      builder: (sheetContext) {
        final colors = sheetContext.catColors;
        final textTheme = Theme.of(sheetContext).textTheme;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Row(
              children: <Widget>[
                Expanded(child: Text('选择食物档案', style: textTheme.titleLarge)),
                IconButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  tooltip: '关闭',
                  icon: const Icon(Icons.close_rounded, size: 20),
                ),
              ],
            ),
            const SizedBox(height: 8),
            for (final item in catalog)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: AppIconBadge(
                  emoji: '🍽️',
                  size: 36,
                  background: colors.wash(colors.sand, opacity: 0.45),
                ),
                title: Text(item.name, style: textTheme.titleSmall),
                subtitle: Text(
                  <String>[
                    item.foodType.label,
                    if (item.brand?.isNotEmpty == true) item.brand!,
                    if (item.flavor?.isNotEmpty == true) item.flavor!,
                  ].join(' · '),
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
                onTap: () => Navigator.of(sheetContext).pop(item),
              ),
          ],
        );
      },
    );
    if (selected == null || !mounted) {
      return;
    }
    setState(() {
      _foodCatalogId = selected.id;
      _foodType = selected.foodType;
      _foodNameController.text = selected.name;
      _brandController.text = selected.brand ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final computed = _computedConsumed;
    final catalog =
        ref.watch(foodCatalogItemsProvider).value ?? const <FoodCatalogItem>[];

    return RecordFormScaffold(
      title: widget.record == null ? '新增饮食' : '编辑饮食',
      formKey: _formKey,
      saving: _saving,
      onSave: _save,
      onDelete: widget.record == null ? null : _delete,
      children: <Widget>[
        const AppSectionHeader(title: '记录时间'),
        AppCard(
          child: RecordWhenFields(
            value: _recordedAt,
            onChanged: (value) => setState(() => _recordedAt = value),
          ),
        ),
        const SizedBox(height: 20),
        const AppSectionHeader(title: '食物'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              OutlinedButton.icon(
                onPressed: catalog.isEmpty ? null : () => _pickFood(catalog),
                icon: const Icon(Icons.menu_book_outlined, size: 18),
                label: Text(catalog.isEmpty ? '食物档案为空' : '从食物档案选择'),
              ),
              if (_foodCatalogId != null) ...<Widget>[
                const SizedBox(height: 6),
                Text(
                  '已关联食物档案；本次记录仍保存名称和品牌快照。',
                  style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                ),
              ],
              const SizedBox(height: 16),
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
                label: '食物名称（选填）',
                controller: _foodNameController,
                hint: '例如：日常主粮',
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: '品牌（选填）',
                controller: _brandController,
                hint: '例如：品牌名',
                textInputAction: TextInputAction.next,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const AppSectionHeader(title: '食量'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              AppTextField(
                key: const Key('feeding-offered-field'),
                label: '投放量（选填）',
                controller: _offeredController,
                hint: '例如：40',
                suffixText: 'g',
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                textInputAction: TextInputAction.next,
                validator: validateOptionalNonNegative,
              ),
              const SizedBox(height: 10),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: _trackLeftover,
                onChanged: (value) {
                  setState(() {
                    _trackLeftover = value;
                    if (!value) {
                      _leftoverController.clear();
                    }
                  });
                },
                title: Text('称了剩余量', style: textTheme.titleSmall),
                subtitle: Text(
                  '未称时，实际摄入量保持未知，不会被当作 0',
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
              ),
              if (_trackLeftover) ...<Widget>[
                const SizedBox(height: 4),
                AppTextField(
                  key: const Key('feeding-leftover-field'),
                  label: '剩余量',
                  controller: _leftoverController,
                  hint: '例如：10',
                  suffixText: 'g',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) {
                    final error = validateRequiredAmount(value, label: '剩余量');
                    if (error != null) {
                      return error;
                    }
                    final offered = parseRecordNumber(_offeredController.text);
                    if (offered == null) {
                      return '请先填写投放量';
                    }
                    if (parseRecordNumber(value)! > offered) {
                      return '剩余量不能大于投放量';
                    }
                    return null;
                  },
                ),
              ],
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.wash(colors.sand, opacity: 0.38),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      Icons.calculate_outlined,
                      size: 17,
                      color: colors.primaryStrong,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        !_trackLeftover
                            ? '实际摄入量未知，首页不会把它算作 0。'
                            : computed == null
                            ? '填写投放量和剩余量后自动计算实际摄入量。'
                            : '实际摄入量：${formatRecordNumber(computed)} g',
                        style: textTheme.bodySmall?.copyWith(
                          fontSize: 11.5,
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
        const SizedBox(height: 20),
        buildRecordMediaSection(),
        const AppSectionHeader(title: '备注'),
        AppCard(
          child: AppTextField(
            label: '备注（选填）',
            controller: _noteController,
            hint: '食欲、剩饭或其他观察……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
        ),
      ],
    );
  }

  static String _numberText(double? value) {
    if (value == null) {
      return '';
    }
    return formatRecordNumber(value);
  }
}
