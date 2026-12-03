import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/medication/domain/medication_catalog_item.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:cat_diary/features/medication/presentation/providers/medication_catalog_providers.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MedicationFormPage extends ConsumerStatefulWidget {
  const MedicationFormPage({super.key, required this.initialDay, this.record});

  final DateTime initialDay;
  final MedicationRecord? record;

  @override
  ConsumerState<MedicationFormPage> createState() => _MedicationFormPageState();
}

class _MedicationFormPageState extends ConsumerState<MedicationFormPage>
    with RecordMediaFormMixin<MedicationFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _doseController;
  late final TextEditingController _doseUnitController;
  late final TextEditingController _routeController;
  late final TextEditingController _noteController;

  late MedicationStatus _status;
  int? _medicationCatalogId;
  late DateTime _recordedAt;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _status = record?.status ?? MedicationStatus.done;
    _medicationCatalogId = record?.medicationId;
    _recordedAt = record?.recordedAt ?? defaultRecordedAt(widget.initialDay);
    _nameController = TextEditingController(text: record?.medicationName ?? '');
    _doseController = TextEditingController(
      text: record?.doseValue == null
          ? ''
          : formatRecordNumber(record!.doseValue),
    );
    _doseUnitController = TextEditingController(text: record?.doseUnit ?? '');
    _routeController = TextEditingController(text: record?.route ?? '');
    _noteController = TextEditingController(text: record?.note ?? '');

    initRecordMedia(
      ownerType: MediaOwnerType.medication,
      ownerId: widget.record?.id,
    );
  }

  @override
  void dispose() {
    disposeRecordMedia();
    _nameController.dispose();
    _doseController.dispose();
    _doseUnitController.dispose();
    _routeController.dispose();
    _noteController.dispose();
    super.dispose();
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

    final draft = MedicationDraft(
      medicationName: _nameController.text,
      medicationId: _medicationCatalogId,
      doseValue: parseRecordNumber(_doseController.text),
      doseUnit: _doseUnitController.text,
      route: _routeController.text,
      status: _status,
      recordedAt: _recordedAt,
      note: _noteController.text,
    );

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final repository = ref.read(medicationRepositoryProvider);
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
        SnackBar(content: Text(mediaFailed ? '用药记录已保存，部分照片处理失败' : '用药记录已保存')),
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
    final confirmed = await confirmDeleteRecord(context, typeLabel: '用药');
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(medicationRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('用药记录已删除')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('删除失败，请稍后再试')));
    }
  }

  Future<void> _pickMedication(List<MedicationCatalogItem> catalog) async {
    final selected = await showAppBottomSheet<MedicationCatalogItem>(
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
                Expanded(child: Text('选择药品档案', style: textTheme.titleLarge)),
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
                  emoji: '💊',
                  size: 36,
                  background: colors.wash(colors.green, opacity: 0.4),
                ),
                title: Text(item.name, style: textTheme.titleSmall),
                subtitle: Text(
                  <String>[
                    if (item.strength?.isNotEmpty == true) item.strength!,
                    if (item.defaultDose?.isNotEmpty == true)
                      '默认剂量 ${item.defaultDose}',
                    if (item.route?.isNotEmpty == true) item.route!,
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
      _medicationCatalogId = selected.id;
      _nameController.text = selected.name;
      _routeController.text = selected.route ?? '';
    });
  }

  @override
  Widget build(BuildContext context) {
    final catalog =
        ref.watch(medicationCatalogItemsProvider).value ??
        const <MedicationCatalogItem>[];
    MedicationCatalogItem? linked;
    for (final item in catalog) {
      if (item.id == _medicationCatalogId) {
        linked = item;
        break;
      }
    }

    return RecordFormScaffold(
      title: widget.record == null ? '新增用药' : '编辑用药',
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
        const AppSectionHeader(title: '用药信息'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              OutlinedButton.icon(
                onPressed: catalog.isEmpty
                    ? null
                    : () => _pickMedication(catalog),
                icon: const Icon(Icons.menu_book_outlined, size: 18),
                label: Text(catalog.isEmpty ? '药品档案为空' : '从药品档案选择'),
              ),
              if (linked?.defaultDose?.isNotEmpty == true) ...<Widget>[
                const SizedBox(height: 6),
                Text(
                  '档案默认剂量：${linked!.defaultDose}',
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(fontSize: 10.5),
                ),
              ],
              const SizedBox(height: 16),
              AppTextField(
                key: const Key('medication-name-field'),
                label: '药品名称',
                controller: _nameController,
                hint: '例如：体内驱虫药',
                textInputAction: TextInputAction.next,
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return '请输入药品名称';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Expanded(
                    child: AppTextField(
                      label: '剂量（选填）',
                      controller: _doseController,
                      hint: '例如：0.5',
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      textInputAction: TextInputAction.next,
                      validator: validateOptionalNonNegative,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: AppTextField(
                      label: '单位（选填）',
                      controller: _doseUnitController,
                      hint: 'ml / 片 / 滴',
                      textInputAction: TextInputAction.next,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              AppTextField(
                label: '给药途径（选填）',
                controller: _routeController,
                hint: '例如：口服、外用',
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              AppChoiceField<MedicationStatus>(
                label: '用药状态',
                value: _status,
                options: const <AppChoiceOption<MedicationStatus>>[
                  AppChoiceOption(label: '已完成', value: MedicationStatus.done),
                  AppChoiceOption(
                    label: '已跳过',
                    value: MedicationStatus.skipped,
                  ),
                  AppChoiceOption(
                    label: '待完成',
                    value: MedicationStatus.pending,
                  ),
                ],
                onChanged: (value) => setState(() => _status = value),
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
            hint: '剂量反应、是否顺利……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
        ),
      ],
    );
  }
}
