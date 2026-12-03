import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class LitterFormPage extends ConsumerStatefulWidget {
  const LitterFormPage({super.key, required this.initialDay, this.record});

  final DateTime initialDay;
  final LitterRecord? record;

  @override
  ConsumerState<LitterFormPage> createState() => _LitterFormPageState();
}

class _LitterFormPageState extends ConsumerState<LitterFormPage>
    with RecordMediaFormMixin<LitterFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final Set<LitterAbnormality> _abnormalities = <LitterAbnormality>{};
  late final TextEditingController _colorController;
  late final TextEditingController _noteController;

  late LitterType _litterType;
  LitterAmountLevel? _amountLevel;
  LitterConsistency? _consistency;
  late DateTime _recordedAt;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _litterType = record?.litterType ?? LitterType.urine;
    _amountLevel = record?.amountLevel;
    _consistency = record?.consistency;
    _recordedAt = record?.recordedAt ?? defaultRecordedAt(widget.initialDay);
    _abnormalities.addAll(record?.abnormalities ?? const <LitterAbnormality>[]);
    _colorController = TextEditingController(text: record?.color ?? '');
    _noteController = TextEditingController(text: record?.note ?? '');

    initRecordMedia(
      ownerType: MediaOwnerType.litter,
      ownerId: widget.record?.id,
    );
  }

  @override
  void dispose() {
    disposeRecordMedia();
    _colorController.dispose();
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

    final sortedAbnormalities = _abnormalities.toList()
      ..sort((a, b) => a.index.compareTo(b.index));
    final draft = LitterDraft(
      litterType: _litterType,
      amountLevel: _amountLevel,
      color: _colorController.text,
      consistency: _litterType == LitterType.stool ? _consistency : null,
      abnormalities: sortedAbnormalities,
      recordedAt: _recordedAt,
      note: _noteController.text,
    );

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final repository = ref.read(litterRepositoryProvider);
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
        SnackBar(content: Text(mediaFailed ? '排泄记录已保存，部分照片处理失败' : '排泄记录已保存')),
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
    final confirmed = await confirmDeleteRecord(context, typeLabel: '排泄');
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(litterRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('排泄记录已删除')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('删除失败，请稍后再试')));
    }
  }

  void _toggleAbnormality(LitterAbnormality value) {
    setState(() {
      if (!_abnormalities.add(value)) {
        _abnormalities.remove(value);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return RecordFormScaffold(
      title: widget.record == null ? '新增排泄' : '编辑排泄',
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
        const AppSectionHeader(title: '排泄情况'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              AppChoiceField<LitterType>(
                label: '排泄类型',
                value: _litterType,
                options: const <AppChoiceOption<LitterType>>[
                  AppChoiceOption(label: '小便', value: LitterType.urine),
                  AppChoiceOption(label: '大便', value: LitterType.stool),
                ],
                onChanged: (value) {
                  setState(() {
                    _litterType = value;
                    if (value == LitterType.urine) {
                      _consistency = null;
                    }
                  });
                },
              ),
              const SizedBox(height: 16),
              AppChoiceField<LitterAmountLevel?>(
                label: '量',
                value: _amountLevel,
                options: const <AppChoiceOption<LitterAmountLevel?>>[
                  AppChoiceOption(label: '未填写', value: null),
                  AppChoiceOption(label: '少量', value: LitterAmountLevel.small),
                  AppChoiceOption(label: '正常', value: LitterAmountLevel.normal),
                  AppChoiceOption(label: '较多', value: LitterAmountLevel.large),
                  AppChoiceOption(
                    label: '不确定',
                    value: LitterAmountLevel.unknown,
                  ),
                ],
                onChanged: (value) => setState(() => _amountLevel = value),
              ),
              if (_litterType == LitterType.stool) ...<Widget>[
                const SizedBox(height: 16),
                AppChoiceField<LitterConsistency?>(
                  label: '形态',
                  value: _consistency,
                  options: const <AppChoiceOption<LitterConsistency?>>[
                    AppChoiceOption(label: '未填写', value: null),
                    AppChoiceOption(
                      label: '成形',
                      value: LitterConsistency.formed,
                    ),
                    AppChoiceOption(label: '偏硬', value: LitterConsistency.hard),
                    AppChoiceOption(label: '偏软', value: LitterConsistency.soft),
                    AppChoiceOption(
                      label: '糊状',
                      value: LitterConsistency.paste,
                    ),
                    AppChoiceOption(
                      label: '水样',
                      value: LitterConsistency.watery,
                    ),
                    AppChoiceOption(
                      label: '不确定',
                      value: LitterConsistency.unknown,
                    ),
                  ],
                  onChanged: (value) => setState(() => _consistency = value),
                ),
              ],
              const SizedBox(height: 16),
              AppTextField(
                key: const Key('litter-color-field'),
                label: '颜色 / 其他观察（选填）',
                controller: _colorController,
                hint: '例如：淡黄色、棕色',
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: 16),
              Text(
                '异常标记（可多选）',
                style: textTheme.bodySmall?.copyWith(
                  color: colors.muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: <Widget>[
                  for (final abnormality in LitterAbnormality.values)
                    AppChoiceChip(
                      label: abnormality.label,
                      selected: _abnormalities.contains(abnormality),
                      onSelected: () => _toggleAbnormality(abnormality),
                    ),
                ],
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
            hint: '猫砂盆、饮水或精神变化……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
        ),
      ],
    );
  }
}
