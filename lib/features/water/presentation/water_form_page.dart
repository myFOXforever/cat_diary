import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class WaterFormPage extends ConsumerStatefulWidget {
  const WaterFormPage({super.key, required this.initialDay, this.record});

  final DateTime initialDay;
  final WaterRecord? record;

  @override
  ConsumerState<WaterFormPage> createState() => _WaterFormPageState();
}

class _WaterFormPageState extends ConsumerState<WaterFormPage>
    with RecordMediaFormMixin<WaterFormPage> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _amountController;
  late final TextEditingController _noteController;

  late WaterSource _source;
  late DateTime _recordedAt;
  late bool _measured;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _source = record?.source ?? WaterSource.direct;
    _measured = record?.measured ?? true;
    _recordedAt = record?.recordedAt ?? defaultRecordedAt(widget.initialDay);
    _amountController = TextEditingController(
      text: record?.amountMl == null
          ? ''
          : formatRecordNumber(record!.amountMl),
    );
    _noteController = TextEditingController(text: record?.note ?? '');

    initRecordMedia(
      ownerType: MediaOwnerType.water,
      ownerId: widget.record?.id,
    );
  }

  @override
  void dispose() {
    disposeRecordMedia();
    _amountController.dispose();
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

    final draft = WaterDraft(
      amountMl: _measured ? parseRecordNumber(_amountController.text) : null,
      source: _source,
      measured: _measured,
      recordedAt: _recordedAt,
      note: _noteController.text,
    );

    FocusScope.of(context).unfocus();
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);

    try {
      final repository = ref.read(waterRepositoryProvider);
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
        SnackBar(content: Text(mediaFailed ? '饮水记录已保存，部分照片处理失败' : '饮水记录已保存')),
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
    final confirmed = await confirmDeleteRecord(context, typeLabel: '饮水');
    if (!confirmed || !mounted) {
      return;
    }

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      await ref.read(waterRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      context.pop();
      messenger.showSnackBar(const SnackBar(content: Text('饮水记录已删除')));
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
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return RecordFormScaffold(
      title: widget.record == null ? '新增饮水' : '编辑饮水',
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
        const AppSectionHeader(title: '饮水'),
        AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              AppChoiceField<WaterSource>(
                label: '饮水来源',
                value: _source,
                options: const <AppChoiceOption<WaterSource>>[
                  AppChoiceOption(label: '主动饮水', value: WaterSource.direct),
                  AppChoiceOption(label: '湿粮摄水', value: WaterSource.wetFood),
                  AppChoiceOption(label: '其他', value: WaterSource.other),
                ],
                helper: '只有“已测量”的主动饮水会进入首页饮水量统计。',
                onChanged: (value) => setState(() => _source = value),
              ),
              const SizedBox(height: 12),
              SwitchListTile.adaptive(
                contentPadding: EdgeInsets.zero,
                value: _measured,
                onChanged: (value) {
                  setState(() {
                    _measured = value;
                    if (!value) {
                      _amountController.clear();
                    }
                  });
                },
                title: Text('已测量水量', style: textTheme.titleSmall),
                subtitle: Text(
                  '未称量时只记录事件，饮水量保持未知',
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
              ),
              if (_measured) ...<Widget>[
                const SizedBox(height: 4),
                AppTextField(
                  key: const Key('water-amount-field'),
                  label: '饮水量',
                  controller: _amountController,
                  hint: '例如：35',
                  suffixText: 'ml',
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  validator: (value) =>
                      validateRequiredAmount(value, label: '饮水量'),
                ),
              ],
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: colors.wash(colors.blue, opacity: 0.35),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Icon(
                      Icons.water_drop_outlined,
                      size: 17,
                      color: colors.primaryStrong,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        '主动饮水和湿粮摄水分开记录，统计时不会重复相加。',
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
            hint: '饮水习惯或异常……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
        ),
      ],
    );
  }
}
