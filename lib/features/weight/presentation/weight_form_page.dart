import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class WeightFormPage extends ConsumerStatefulWidget {
  const WeightFormPage({super.key, required this.initialDay, this.record});

  final DateTime initialDay;
  final WeightRecord? record;

  @override
  ConsumerState<WeightFormPage> createState() => _WeightFormPageState();
}

class _WeightFormPageState extends ConsumerState<WeightFormPage>
    with RecordMediaFormMixin<WeightFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _weightController;
  late final TextEditingController _noteController;

  late DateTime _recordedAt;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _recordedAt = record?.recordedAt ?? defaultRecordedAt(widget.initialDay);
    _weightController = TextEditingController(
      text: record == null
          ? ''
          : formatRecordNumber(record.weightKg, digits: 2),
    );
    _noteController = TextEditingController(text: record?.note ?? '');

    initRecordMedia(
      ownerType: MediaOwnerType.weight,
      ownerId: widget.record?.id,
    );
  }

  @override
  void dispose() {
    disposeRecordMedia();
    _weightController.dispose();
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

    final weight = parseRecordNumber(_weightController.text)!;
    final draft = WeightDraft(
      weightKg: weight,
      recordedAt: _recordedAt,
      note: _noteController.text,
    );

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final repository = ref.read(weightRepositoryProvider);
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
        SnackBar(content: Text(mediaFailed ? '体重记录已保存，部分照片处理失败' : '体重记录已保存')),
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
    final confirmed = await confirmDeleteRecord(context, typeLabel: '体重');
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(weightRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('体重记录已删除')));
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
    return RecordFormScaffold(
      title: widget.record == null ? '新增体重' : '编辑体重',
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
        const AppSectionHeader(title: '体重'),
        AppCard(
          child: AppTextField(
            key: const Key('weight-kg-field'),
            label: '体重',
            controller: _weightController,
            hint: '例如：3.9',
            suffixText: 'kg',
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            autofocus: widget.record == null,
            validator: (value) {
              final error = validateRequiredAmount(value, label: '体重');
              if (error != null) {
                return error;
              }
              final weight = parseRecordNumber(value)!;
              if (weight <= 0) {
                return '体重必须大于 0';
              }
              return null;
            },
          ),
        ),
        const SizedBox(height: 20),
        buildRecordMediaSection(),
        const AppSectionHeader(title: '备注'),
        AppCard(
          child: AppTextField(
            label: '备注（选填）',
            controller: _noteController,
            hint: '称重条件或变化……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
        ),
      ],
    );
  }
}
