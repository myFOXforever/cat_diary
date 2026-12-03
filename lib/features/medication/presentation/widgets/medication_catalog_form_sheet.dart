import 'package:cat_diary/features/medication/domain/medication_catalog_item.dart';
import 'package:cat_diary/features/medication/presentation/providers/medication_catalog_providers.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showMedicationCatalogFormSheet(
  BuildContext context, {
  required int catId,
  MedicationCatalogItem? item,
}) {
  return showAppBottomSheet<void>(
    context,
    builder: (_) => MedicationCatalogFormSheet(catId: catId, item: item),
  );
}

class MedicationCatalogFormSheet extends ConsumerStatefulWidget {
  const MedicationCatalogFormSheet({super.key, required this.catId, this.item});

  final int catId;
  final MedicationCatalogItem? item;

  @override
  ConsumerState<MedicationCatalogFormSheet> createState() =>
      _MedicationCatalogFormSheetState();
}

class _MedicationCatalogFormSheetState
    extends ConsumerState<MedicationCatalogFormSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _strengthController;
  late final TextEditingController _doseController;
  late final TextEditingController _routeController;
  late final TextEditingController _instructionsController;
  late final TextEditingController _vetController;

  bool _saving = false;

  bool get _isEditing => widget.item != null;

  @override
  void initState() {
    super.initState();
    final item = widget.item;
    _nameController = TextEditingController(text: item?.name ?? '');
    _strengthController = TextEditingController(text: item?.strength ?? '');
    _doseController = TextEditingController(text: item?.defaultDose ?? '');
    _routeController = TextEditingController(text: item?.route ?? '');
    _instructionsController = TextEditingController(
      text: item?.instructions ?? '',
    );
    _vetController = TextEditingController(text: item?.prescribingVet ?? '');
  }

  @override
  void dispose() {
    _nameController.dispose();
    _strengthController.dispose();
    _doseController.dispose();
    _routeController.dispose();
    _instructionsController.dispose();
    _vetController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_saving || _formKey.currentState?.validate() != true) {
      return;
    }
    final draft = MedicationCatalogDraft(
      name: _nameController.text,
      strength: _strengthController.text,
      defaultDose: _doseController.text,
      route: _routeController.text,
      instructions: _instructionsController.text,
      prescribingVet: _vetController.text,
    );

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final repository = ref.read(medicationCatalogRepositoryProvider);
      if (widget.item == null) {
        await repository.create(widget.catId, draft);
      } else {
        await repository.update(widget.item!.id, draft);
      }
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(const SnackBar(content: Text('药品档案已保存')));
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
        title: const Text('删除药品档案？'),
        content: const Text('历史用药记录会保留药品名称快照，不会受影响。'),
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
      await ref.read(medicationCatalogRepositoryProvider).delete(item.id);
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(const SnackBar(content: Text('药品档案已删除')));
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
                      _isEditing ? '编辑药品' : '新增药品',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 3),
                    Text('用药记录使用名称快照，档案修改不回写历史', style: textTheme.bodySmall),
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
          AppTextField(
            key: const Key('medication-catalog-name-field'),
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
          AppTextField(
            label: '规格（选填）',
            controller: _strengthController,
            hint: '例如：10mg/片',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '默认剂量（选填）',
            controller: _doseController,
            hint: '例如：半片 / 0.5 ml',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '给药途径（选填）',
            controller: _routeController,
            hint: '例如：口服、外用',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '用法与医嘱（选填）',
            controller: _instructionsController,
            hint: '例如：饭后服用，连续 3 天',
            maxLines: 2,
            textInputAction: TextInputAction.newline,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '处方兽医（选填）',
            controller: _vetController,
            hint: '例如：XX 宠物医院',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 20),
          AppButton(
            key: const Key('medication-catalog-save-button'),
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
