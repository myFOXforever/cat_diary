import 'package:cat_diary/app/theme/app_colors.dart';
import 'package:cat_diary/features/environment/presentation/environment_form_page.dart';
import 'package:cat_diary/features/feeding/presentation/feeding_form_page.dart';
import 'package:cat_diary/features/litter/presentation/litter_form_page.dart';
import 'package:cat_diary/features/medication/presentation/medication_form_page.dart';
import 'package:cat_diary/features/mood/presentation/mood_form_page.dart';
import 'package:cat_diary/features/photo/presentation/photo_record_form_page.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:cat_diary/features/water/presentation/water_form_page.dart';
import 'package:cat_diary/features/weight/presentation/weight_form_page.dart';
import 'package:cat_diary/shared/models/record_type.dart';
import 'package:cat_diary/shared/widgets/app_buttons.dart';
import 'package:cat_diary/shared/widgets/app_empty_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

class RecordEntryPage extends ConsumerWidget {
  const RecordEntryPage({
    super.key,
    required this.typeName,
    required this.day,
    this.recordId,
  });

  final String? typeName;
  final DateTime day;
  final int? recordId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final type = _parseType(typeName);
    if (type == null || !type.isCoreRecord) {
      return const _RecordProblemPage(title: '添加记录', message: '这种记录类型还没有开放。');
    }

    if (recordId == null) {
      return _createForm(type);
    }

    return switch (type) {
      RecordType.feeding => _load(
        ref.watch(feedingRecordByIdProvider(recordId!)),
        (record) => FeedingFormPage(initialDay: day, record: record),
      ),
      RecordType.water => _load(
        ref.watch(waterRecordByIdProvider(recordId!)),
        (record) => WaterFormPage(initialDay: day, record: record),
      ),
      RecordType.litter => _load(
        ref.watch(litterRecordByIdProvider(recordId!)),
        (record) => LitterFormPage(initialDay: day, record: record),
      ),
      RecordType.weight => _load(
        ref.watch(weightRecordByIdProvider(recordId!)),
        (record) => WeightFormPage(initialDay: day, record: record),
      ),
      RecordType.medication => _load(
        ref.watch(medicationRecordByIdProvider(recordId!)),
        (record) => MedicationFormPage(initialDay: day, record: record),
      ),
      RecordType.mood => _load(
        ref.watch(moodRecordByIdProvider(recordId!)),
        (record) => MoodFormPage(initialDay: day, record: record),
      ),
      RecordType.environment => _load(
        ref.watch(environmentRecordByIdProvider(recordId!)),
        (record) => EnvironmentFormPage(initialDay: day, record: record),
      ),
      RecordType.photo => _load(
        ref.watch(photoRecordByIdProvider(recordId!)),
        (record) => PhotoRecordFormPage(initialDay: day, record: record),
      ),
      _ => const _RecordProblemPage(title: '编辑记录', message: '这种记录类型还没有开放。'),
    };
  }

  Widget _createForm(RecordType type) {
    return switch (type) {
      RecordType.feeding => FeedingFormPage(initialDay: day),
      RecordType.water => WaterFormPage(initialDay: day),
      RecordType.litter => LitterFormPage(initialDay: day),
      RecordType.weight => WeightFormPage(initialDay: day),
      RecordType.medication => MedicationFormPage(initialDay: day),
      RecordType.mood => MoodFormPage(initialDay: day),
      RecordType.environment => EnvironmentFormPage(initialDay: day),
      RecordType.photo => PhotoRecordFormPage(initialDay: day),
      _ => const _RecordProblemPage(title: '添加记录', message: '这种记录类型还没有开放。'),
    };
  }

  Widget _load<T>(AsyncValue<T?> value, Widget Function(T record) builder) {
    return value.when(
      data: (record) {
        if (record == null) {
          return const _RecordProblemPage(
            title: '记录不存在',
            message: '这条记录可能已经被删除了。',
          );
        }
        return builder(record);
      },
      loading: () => const _RecordProblemPage(title: '加载记录', showLoading: true),
      error: (error, stackTrace) =>
          const _RecordProblemPage(title: '加载失败', message: '记录暂时无法读取，请稍后再试。'),
    );
  }

  static RecordType? _parseType(String? name) {
    for (final type in RecordType.values) {
      if (type.name == name) {
        return type;
      }
    }
    return null;
  }
}

class _RecordProblemPage extends StatelessWidget {
  const _RecordProblemPage({
    required this.title,
    this.message,
    this.showLoading = false,
  });

  final String title;
  final String? message;
  final bool showLoading;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.catColors.background,
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        top: false,
        child: Center(
          child: showLoading
              ? const CircularProgressIndicator()
              : AppEmptyState(
                  emoji: '🐾',
                  title: message ?? '无法打开记录',
                  action: AppButton(
                    label: '返回',
                    variant: AppButtonVariant.secondary,
                    onPressed: () => Navigator.of(context).maybePop(),
                  ),
                ),
        ),
      ),
    );
  }
}
