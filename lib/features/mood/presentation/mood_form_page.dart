import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class MoodFormPage extends ConsumerStatefulWidget {
  const MoodFormPage({super.key, required this.initialDay, this.record});

  final DateTime initialDay;
  final MoodRecord? record;

  @override
  ConsumerState<MoodFormPage> createState() => _MoodFormPageState();
}

class _MoodFormPageState extends ConsumerState<MoodFormPage>
    with RecordMediaFormMixin<MoodFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final Set<MoodSymptom> _symptoms = <MoodSymptom>{};
  late final TextEditingController _noteController;

  int? _moodLevel;
  AppetiteLevel? _appetiteLevel;
  ActivityLevel? _activityLevel;
  late DateTime _recordedAt;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _moodLevel = record?.moodLevel;
    _appetiteLevel = record?.appetiteLevel;
    _activityLevel = record?.activityLevel;
    _symptoms.addAll(record?.symptoms ?? const <MoodSymptom>[]);
    _recordedAt = record?.recordedAt ?? defaultRecordedAt(widget.initialDay);
    _noteController = TextEditingController(text: record?.note ?? '');

    initRecordMedia(ownerType: MediaOwnerType.mood, ownerId: widget.record?.id);
  }

  @override
  void dispose() {
    disposeRecordMedia();
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final form = _formKey.currentState;
    if (_saving || form == null || !form.validate()) {
      return;
    }
    if (_moodLevel == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('请选择精神状态')));
      return;
    }
    final catId = ref.read(primaryCatIdProvider);
    if (catId == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('还没有猫咪档案')));
      return;
    }

    final sortedSymptoms = _symptoms.toList()
      ..sort((a, b) => a.index.compareTo(b.index));
    final draft = MoodDraft(
      moodLevel: _moodLevel,
      appetiteLevel: _appetiteLevel,
      activityLevel: _activityLevel,
      symptoms: sortedSymptoms,
      recordedAt: _recordedAt,
      note: _noteController.text,
    );

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final repository = ref.read(moodRepositoryProvider);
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
        SnackBar(content: Text(mediaFailed ? '状态记录已保存，部分照片处理失败' : '状态记录已保存')),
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
    final confirmed = await confirmDeleteRecord(context, typeLabel: '状态');
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(moodRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('状态记录已删除')));
    } on Object {
      if (!mounted) {
        return;
      }
      setState(() => _saving = false);
      messenger.showSnackBar(const SnackBar(content: Text('删除失败，请稍后再试')));
    }
  }

  void _toggleSymptom(MoodSymptom symptom) {
    setState(() {
      if (!_symptoms.add(symptom)) {
        _symptoms.remove(symptom);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return RecordFormScaffold(
      title: widget.record == null ? '记录状态' : '编辑状态',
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
        const AppSectionHeader(title: '精神状态'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                '整体精神',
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
                  for (var level = 1; level <= 5; level++)
                    AppChoiceChip(
                      label: moodLevelLabel(level),
                      selected: _moodLevel == level,
                      onSelected: () => setState(() => _moodLevel = level),
                    ),
                ],
              ),
              const SizedBox(height: 16),
              AppChoiceField<AppetiteLevel?>(
                label: '食欲',
                value: _appetiteLevel,
                options: const <AppChoiceOption<AppetiteLevel?>>[
                  AppChoiceOption(label: '未填写', value: null),
                  AppChoiceOption(
                    label: '食欲增加',
                    value: AppetiteLevel.increased,
                  ),
                  AppChoiceOption(label: '食欲正常', value: AppetiteLevel.normal),
                  AppChoiceOption(
                    label: '食欲下降',
                    value: AppetiteLevel.decreased,
                  ),
                  AppChoiceOption(label: '拒食', value: AppetiteLevel.refused),
                ],
                onChanged: (value) => setState(() => _appetiteLevel = value),
              ),
              const SizedBox(height: 16),
              AppChoiceField<ActivityLevel?>(
                label: '活动量',
                value: _activityLevel,
                options: const <AppChoiceOption<ActivityLevel?>>[
                  AppChoiceOption(label: '未填写', value: null),
                  AppChoiceOption(
                    label: '非常活跃',
                    value: ActivityLevel.veryActive,
                  ),
                  AppChoiceOption(label: '活跃', value: ActivityLevel.active),
                  AppChoiceOption(label: '正常', value: ActivityLevel.normal),
                  AppChoiceOption(label: '安静', value: ActivityLevel.quiet),
                  AppChoiceOption(label: '精神很低', value: ActivityLevel.low),
                ],
                onChanged: (value) => setState(() => _activityLevel = value),
              ),
              const SizedBox(height: 16),
              Text(
                '异常表现（可多选）',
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
                  for (final symptom in MoodSymptom.values)
                    AppChoiceChip(
                      label: symptom.label,
                      selected: _symptoms.contains(symptom),
                      onSelected: () => _toggleSymptom(symptom),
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
            hint: '观察到的心情、活动或异常……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
        ),
      ],
    );
  }
}
