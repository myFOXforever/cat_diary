import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/core/utils/app_dates.dart';
import 'package:cat_diary/features/medical/domain/medical_record.dart';
import 'package:cat_diary/features/medical/presentation/providers/medical_providers.dart';
import 'package:cat_diary/features/medical/presentation/widgets/medical_record_form_sheet.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/shared/widgets/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class MedicalRecordsPage extends ConsumerWidget {
  const MedicalRecordsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final catId = ref.watch(primaryCatIdProvider);
    final records = ref.watch(medicalRecordsProvider);
    final colors = context.catColors;

    Future<void> openForm({MedicalRecord? record}) async {
      if (catId == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('还没有猫咪档案')));
        return;
      }
      await showMedicalRecordFormSheet(context, catId: catId, record: record);
    }

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        title: const Text('病历'),
        actions: <Widget>[
          IconButton(
            onPressed: () => openForm(),
            tooltip: '新增病历',
            icon: const Icon(Icons.add_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        top: false,
        child: records.when(
          data: (list) {
            if (list.isEmpty) {
              return SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
                child: AppCard(
                  child: AppEmptyState(
                    emoji: '🏥',
                    title: '还没有病历',
                    message: '记录就诊、诊断与治疗方案，方便复诊时回看。',
                    action: AppButton(
                      label: '新增病历',
                      icon: Icons.add_rounded,
                      onPressed: () => openForm(),
                    ),
                  ),
                ),
              );
            }
            return ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 40),
              itemCount: list.length,
              separatorBuilder: (context, index) => const SizedBox(height: 10),
              itemBuilder: (context, index) {
                final record = list[index];
                return _MedicalRecordTile(
                  record: record,
                  onTap: () => openForm(record: record),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, stackTrace) => const Center(
            child: AppEmptyState(
              emoji: '🌧️',
              title: '病历加载失败',
              message: '请稍后再试。',
            ),
          ),
        ),
      ),
    );
  }
}

class _MedicalRecordTile extends StatelessWidget {
  const _MedicalRecordTile({required this.record, required this.onTap});

  final MedicalRecord record;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.catColors;
    final textTheme = Theme.of(context).textTheme;
    final parts = <String>[
      if (record.clinic?.isNotEmpty == true) record.clinic!,
      if (record.veterinarian?.isNotEmpty == true) record.veterinarian!,
    ];

    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: colors.wash(colors.blue, opacity: 0.4),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text('🏥', style: TextStyle(fontSize: 20)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(record.title, style: textTheme.titleSmall),
                const SizedBox(height: 2),
                Text(
                  AppDates.shortDayLabel(record.visitAt),
                  style: textTheme.bodySmall?.copyWith(fontSize: 11),
                ),
                if (parts.isNotEmpty) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    parts.join(' · '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                  ),
                ],
                if (record.diagnosis?.isNotEmpty == true) ...<Widget>[
                  const SizedBox(height: 2),
                  Text(
                    '诊断：${record.diagnosis}',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall?.copyWith(fontSize: 10.5),
                  ),
                ],
                if (record.followUpAt != null) ...<Widget>[
                  const SizedBox(height: 3),
                  AppPill(
                    label: '复诊 ${AppDates.shortDayLabel(record.followUpAt!)}',
                    icon: Icons.event_repeat_rounded,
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
