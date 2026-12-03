import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/media/media_models.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/medical/data/nearby_hospital_service.dart';
import 'package:cat_diary/features/medical/domain/medical_record.dart';
import 'package:cat_diary/features/medical/domain/nearby_hospital.dart';
import 'package:cat_diary/features/medical/presentation/providers/medical_providers.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_form_fields.dart';
import 'package:cat_diary/features/records/presentation/widgets/record_media_mixin.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

Future<void> showMedicalRecordFormSheet(
  BuildContext context, {
  required int catId,
  MedicalRecord? record,
}) {
  return showAppBottomSheet<void>(
    context,
    builder: (_) => MedicalRecordFormSheet(catId: catId, record: record),
  );
}

class MedicalRecordFormSheet extends ConsumerStatefulWidget {
  const MedicalRecordFormSheet({super.key, required this.catId, this.record});

  final int catId;
  final MedicalRecord? record;

  @override
  ConsumerState<MedicalRecordFormSheet> createState() =>
      _MedicalRecordFormSheetState();
}

class _MedicalRecordFormSheetState extends ConsumerState<MedicalRecordFormSheet>
    with RecordMediaFormMixin<MedicalRecordFormSheet> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  late final TextEditingController _titleController;
  late final TextEditingController _clinicController;
  late final TextEditingController _vetController;
  late final TextEditingController _diagnosisController;
  late final TextEditingController _treatmentController;
  late final TextEditingController _medicationsController;
  late final TextEditingController _noteController;

  late DateTime _visitAt;
  DateTime? _followUpAt;
  bool _saving = false;
  bool _findingHospital = false;

  bool get _isEditing => widget.record != null;

  @override
  void initState() {
    super.initState();
    final record = widget.record;
    _visitAt = record?.visitAt ?? defaultRecordedAt(DateTime.now());
    _followUpAt = record?.followUpAt;
    _titleController = TextEditingController(text: record?.title ?? '');
    _clinicController = TextEditingController(text: record?.clinic ?? '');
    _vetController = TextEditingController(text: record?.veterinarian ?? '');
    _diagnosisController = TextEditingController(text: record?.diagnosis ?? '');
    _treatmentController = TextEditingController(text: record?.treatment ?? '');
    _medicationsController = TextEditingController(
      text: record?.medicationsText ?? '',
    );
    _noteController = TextEditingController(text: record?.note ?? '');
    initRecordMedia(
      ownerType: MediaOwnerType.medical,
      ownerId: widget.record?.id,
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _clinicController.dispose();
    _vetController.dispose();
    _diagnosisController.dispose();
    _treatmentController.dispose();
    _medicationsController.dispose();
    _noteController.dispose();
    disposeRecordMedia();
    super.dispose();
  }

  Future<void> _pickFollowUp() async {
    final now = DateTime.now();
    final picked = await showAppDatePicker(
      context,
      initialDate: _followUpAt ?? now,
      lastDate: DateTime(now.year + 5),
      helpText: '选择复诊日期',
    );
    if (picked == null || !mounted) {
      return;
    }
    setState(() => _followUpAt = picked);
  }

  Future<void> _pickNearbyHospital() async {
    if (_findingHospital) {
      return;
    }
    setState(() => _findingHospital = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final result = await ref.read(nearbyHospitalServiceProvider).findNearby();
      if (!mounted) {
        return;
      }
      if (result.hospitals.isEmpty) {
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              result.approximateLocation
                  ? '网络大致位置附近没有找到宠物医院，请稍后再试'
                  : '附近 5 公里内没有找到宠物医院',
            ),
          ),
        );
        return;
      }
      final selected = await showAppBottomSheet<NearbyHospital>(
        context,
        builder: (_) => _NearbyHospitalSheet(
          hospitals: result.hospitals,
          approximateLocation: result.approximateLocation,
        ),
      );
      if (selected != null && mounted) {
        setState(() => _clinicController.text = selected.name);
      }
    } on NearbyHospitalException catch (error) {
      if (mounted) {
        messenger.showSnackBar(SnackBar(content: Text(error.message)));
      }
    } on Object {
      if (mounted) {
        messenger.showSnackBar(const SnackBar(content: Text('查找附近医院失败，请稍后再试')));
      }
    } finally {
      if (mounted) {
        setState(() => _findingHospital = false);
      }
    }
  }

  Future<void> _save() async {
    if (_saving || _formKey.currentState?.validate() != true) {
      return;
    }
    final draft = MedicalRecordDraft(
      visitAt: _visitAt,
      title: _titleController.text,
      clinic: _clinicController.text,
      veterinarian: _vetController.text,
      diagnosis: _diagnosisController.text,
      treatment: _treatmentController.text,
      medicationsText: _medicationsController.text,
      followUpAt: _followUpAt,
      note: _noteController.text,
    );

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final repository = ref.read(medicalRepositoryProvider);
      final int recordId;
      if (widget.record == null) {
        recordId = await repository.create(widget.catId, draft);
      } else {
        recordId = widget.record!.id;
        await repository.update(recordId, draft);
      }

      var mediaFailed = false;
      try {
        await applyRecordMedia(catId: widget.catId, recordId: recordId);
      } on Object {
        mediaFailed = true;
      }

      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(
        SnackBar(content: Text(mediaFailed ? '病历已保存，部分图片处理失败' : '病历已保存')),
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
    if (record == null) {
      return;
    }
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('删除病历？'),
        content: const Text('删除后无法恢复。'),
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
      await ref.read(medicalRepositoryProvider).delete(record.id);
      try {
        await deleteRecordMedia(record.id);
      } on Object {
        // 记录已删除；附件清理失败时保留孤儿文件供后续清理。
      }
      if (!mounted) {
        return;
      }
      Navigator.of(context).pop();
      messenger.showSnackBar(const SnackBar(content: Text('病历已删除')));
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
                      _isEditing ? '编辑病历' : '新增病历',
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 3),
                    Text('就诊、诊断与治疗记录', style: textTheme.bodySmall),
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
            key: const Key('medical-title-field'),
            label: '就诊原因 / 标题',
            controller: _titleController,
            hint: '例如：呕吐就诊',
            textInputAction: TextInputAction.next,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return '请输入就诊原因';
              }
              return null;
            },
          ),
          const SizedBox(height: 16),
          Text(
            '就诊时间',
            style: textTheme.bodySmall?.copyWith(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          RecordWhenFields(
            value: _visitAt,
            onChanged: (value) => setState(() => _visitAt = value),
          ),
          const SizedBox(height: 16),
          AppTextField(
            key: const Key('medical-clinic-field'),
            label: '医院（选填）',
            controller: _clinicController,
            hint: '例如：XX 宠物医院',
            textInputAction: TextInputAction.next,
          ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              key: const Key('medical-nearby-hospital-button'),
              onPressed: _findingHospital ? null : _pickNearbyHospital,
              icon: _findingHospital
                  ? const SizedBox(
                      width: 16,
                      height: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.my_location_rounded, size: 18),
              label: Text(_findingHospital ? '正在定位…' : '定位查找附近医院'),
            ),
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '兽医（选填）',
            controller: _vetController,
            hint: '例如：李医生',
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '诊断（选填）',
            controller: _diagnosisController,
            hint: '诊断结果',
            maxLines: 2,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '治疗方案（选填）',
            controller: _treatmentController,
            hint: '检查、处置或手术……',
            maxLines: 2,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppTextField(
            label: '用药（选填）',
            controller: _medicationsController,
            hint: '药品名称、剂量和用法',
            maxLines: 2,
            textInputAction: TextInputAction.next,
          ),
          const SizedBox(height: 16),
          AppPickerField(
            label: '复诊日期（选填）',
            value: _followUpAt == null
                ? ''
                : AppDates.shortDayLabel(_followUpAt!),
            icon: Icons.event_repeat_rounded,
            placeholder: '选择复诊日期',
            onTap: _pickFollowUp,
          ),
          if (_followUpAt != null)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () => setState(() => _followUpAt = null),
                child: const Text('清除复诊日期'),
              ),
            ),
          buildRecordMediaSection(),
          const SizedBox(height: 16),
          AppTextField(
            label: '备注（选填）',
            controller: _noteController,
            hint: '其他需要回看的信息……',
            maxLines: 3,
            textInputAction: TextInputAction.newline,
          ),
          const SizedBox(height: 20),
          AppButton(
            key: const Key('medical-save-button'),
            label: _saving ? '保存中…' : '保存病历',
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
              child: const Text('删除病历'),
            ),
          ],
        ],
      ),
    );
  }
}

class _NearbyHospitalSheet extends StatelessWidget {
  const _NearbyHospitalSheet({
    required this.hospitals,
    required this.approximateLocation,
  });

  final List<NearbyHospital> hospitals;
  final bool approximateLocation;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text('附近的宠物医院', style: textTheme.titleLarge),
                  const SizedBox(height: 3),
                  Text(
                    '按距离排序 · 数据来自 OpenStreetMap',
                    style: textTheme.bodySmall,
                  ),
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
        const SizedBox(height: 12),
        AppCard(
          padding: EdgeInsets.zero,
          child: Column(
            children: <Widget>[
              for (
                var index = 0;
                index < hospitals.length;
                index++
              ) ...<Widget>[
                _NearbyHospitalTile(
                  hospital: hospitals[index],
                  onTap: () => Navigator.of(context).pop(hospitals[index]),
                ),
                if (index != hospitals.length - 1)
                  Divider(
                    height: 1,
                    indent: 60,
                    endIndent: 14,
                    color: colors.border,
                  ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 10),
        Text(
          approximateLocation
              ? '当前使用网络大致位置，搜索结果可能不在附近。医院信息来自开放地图，建议就诊前电话确认。'
              : '医院信息来自开放地图，建议就诊前电话确认。定位仅用于本次搜索。',
          style: textTheme.bodySmall?.copyWith(
            fontSize: 10.5,
            color: colors.muted,
          ),
        ),
      ],
    );
  }
}

class _NearbyHospitalTile extends StatelessWidget {
  const _NearbyHospitalTile({required this.hospital, required this.onTap});

  final NearbyHospital hospital;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
        child: Row(
          children: <Widget>[
            Container(
              width: 36,
              height: 36,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: colors.wash(colors.blue, opacity: 0.4),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Text('🏥', style: TextStyle(fontSize: 17)),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    hospital.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall,
                  ),
                  if (hospital.address?.isNotEmpty == true) ...<Widget>[
                    const SizedBox(height: 2),
                    Text(
                      hospital.address!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                    ),
                  ],
                ],
              ),
            ),
            if (hospital.distanceMeters != null) ...<Widget>[
              const SizedBox(width: 8),
              AppPill(label: _formatHospitalDistance(hospital.distanceMeters!)),
            ],
            const SizedBox(width: 4),
            Icon(Icons.chevron_right_rounded, size: 18, color: colors.muted),
          ],
        ),
      ),
    );
  }
}

String _formatHospitalDistance(double meters) {
  if (meters < 1000) {
    return '${meters.round()} m';
  }
  return '${(meters / 1000).toStringAsFixed(1)} km';
}
