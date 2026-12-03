import 'package:cat_diary/features/environment/domain/environment_record.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/photo/domain/photo_record.dart';
import 'package:cat_diary/features/records/domain/day_records.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:cat_diary/shared/models/record_type.dart';

class RecordTimelineEntry {
  const RecordTimelineEntry({
    required this.type,
    required this.recordId,
    required this.recordedAt,
    required this.detail,
    this.note,
  });

  final RecordType type;
  final int recordId;
  final DateTime recordedAt;
  final String detail;
  final String? note;
}

List<RecordTimelineEntry> buildTimelineEntries(DayRecords data) {
  return buildTimelineEntriesFromLists(
    feeding: data.feeding,
    water: data.water,
    litter: data.litter,
    weight: data.weight,
    medication: data.medication,
    mood: data.mood,
    environment: data.environment,
    photos: data.photos,
  );
}

List<RecordTimelineEntry> buildTimelineEntriesFromLists({
  required List<FeedingRecord> feeding,
  required List<WaterRecord> water,
  required List<LitterRecord> litter,
  required List<WeightRecord> weight,
  required List<MedicationRecord> medication,
  required List<MoodRecord> mood,
  required List<EnvironmentRecord> environment,
  required List<PhotoRecord> photos,
}) {
  final entries = <RecordTimelineEntry>[
    for (final record in feeding)
      RecordTimelineEntry(
        type: RecordType.feeding,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
    for (final record in water)
      RecordTimelineEntry(
        type: RecordType.water,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
    for (final record in litter)
      RecordTimelineEntry(
        type: RecordType.litter,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
    for (final record in weight)
      RecordTimelineEntry(
        type: RecordType.weight,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
    for (final record in medication)
      RecordTimelineEntry(
        type: RecordType.medication,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
    for (final record in mood)
      RecordTimelineEntry(
        type: RecordType.mood,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
    for (final record in environment)
      RecordTimelineEntry(
        type: RecordType.environment,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
    for (final record in photos)
      RecordTimelineEntry(
        type: RecordType.photo,
        recordId: record.id,
        recordedAt: record.recordedAt,
        detail: record.displayDetail,
        note: record.note,
      ),
  ];

  entries.sort((a, b) {
    final byTime = b.recordedAt.compareTo(a.recordedAt);
    return byTime != 0 ? byTime : b.recordId.compareTo(a.recordId);
  });
  return entries;
}

extension FoodTypeDisplay on FoodType {
  String get label => switch (this) {
    FoodType.dryFood => '猫粮',
    FoodType.treat => '猫条',
    FoodType.can => '罐头',
    FoodType.pouch => '餐包',
    FoodType.freezeDried => '冻干',
    FoodType.other => '其他',
  };
}

extension WaterSourceDisplay on WaterSource {
  String get label => switch (this) {
    WaterSource.direct => '主动饮水',
    WaterSource.wetFood => '湿粮摄水',
    WaterSource.other => '其他来源',
  };
}

extension LitterTypeDisplay on LitterType {
  String get label => switch (this) {
    LitterType.urine => '小便',
    LitterType.stool => '大便',
  };
}

extension LitterAmountDisplay on LitterAmountLevel {
  String get label => switch (this) {
    LitterAmountLevel.small => '少量',
    LitterAmountLevel.normal => '正常',
    LitterAmountLevel.large => '较多',
    LitterAmountLevel.unknown => '不确定',
  };
}

extension LitterConsistencyDisplay on LitterConsistency {
  String get label => switch (this) {
    LitterConsistency.formed => '成形',
    LitterConsistency.hard => '偏硬',
    LitterConsistency.soft => '偏软',
    LitterConsistency.paste => '糊状',
    LitterConsistency.watery => '水样',
    LitterConsistency.unknown => '不确定',
  };
}

extension LitterAbnormalityDisplay on LitterAbnormality {
  String get label => switch (this) {
    LitterAbnormality.blood => '带血',
    LitterAbnormality.mucus => '黏液',
    LitterAbnormality.straining => '费力',
    LitterAbnormality.other => '其他异常',
  };
}

extension FeedingRecordDisplay on FeedingRecord {
  String get displayDetail {
    final parts = <String>[
      foodType.label,
      if (foodName?.isNotEmpty == true) foodName!,
      if (brand?.isNotEmpty == true) brand!,
    ];
    if (offeredG != null) {
      parts.add('投放 ${formatRecordNumber(offeredG)}g');
    }
    parts.add(
      consumedKnown && consumedG != null
          ? '摄入 ${formatRecordNumber(consumedG)}g'
          : '摄入未知',
    );
    return parts.join(' · ');
  }
}

extension WaterRecordDisplay on WaterRecord {
  String get displayDetail {
    if (!measured) {
      return '${source.label} · 未测量';
    }
    return '${source.label} · '
        '${amountMl == null ? '—' : '${formatRecordNumber(amountMl)}ml'}';
  }
}

extension LitterRecordDisplay on LitterRecord {
  String get displayDetail {
    final parts = <String>[
      litterType.label,
      if (amountLevel != null) amountLevel!.label,
      if (consistency != null) consistency!.label,
      if (color?.isNotEmpty == true) color!,
      for (final abnormality in abnormalities) abnormality.label,
    ];
    return parts.join(' · ');
  }
}

extension WeightRecordDisplay on WeightRecord {
  String get displayDetail => '${formatRecordNumber(weightKg, digits: 2)} kg';
}

String formatRecordNumber(double? value, {int digits = 1}) {
  if (value == null) {
    return '—';
  }
  final fixed = value.toStringAsFixed(digits);
  if (!fixed.contains('.')) {
    return fixed;
  }
  return fixed.replaceFirst(RegExp(r'\.?0+$'), '');
}

extension MedicationStatusDisplay on MedicationStatus {
  String get label => switch (this) {
    MedicationStatus.done => '已完成',
    MedicationStatus.skipped => '已跳过',
    MedicationStatus.pending => '待完成',
  };
}

extension AppetiteLevelDisplay on AppetiteLevel {
  String get label => switch (this) {
    AppetiteLevel.increased => '食欲增加',
    AppetiteLevel.normal => '食欲正常',
    AppetiteLevel.decreased => '食欲下降',
    AppetiteLevel.refused => '拒食',
  };
}

extension ActivityLevelDisplay on ActivityLevel {
  String get label => switch (this) {
    ActivityLevel.veryActive => '非常活跃',
    ActivityLevel.active => '活跃',
    ActivityLevel.normal => '正常',
    ActivityLevel.quiet => '安静',
    ActivityLevel.low => '精神很低',
  };
}

extension MoodSymptomDisplay on MoodSymptom {
  String get label => switch (this) {
    MoodSymptom.vomiting => '呕吐',
    MoodSymptom.diarrhea => '软便/腹泻',
    MoodSymptom.sneezing => '打喷嚏',
    MoodSymptom.coughing => '咳嗽',
    MoodSymptom.itching => '抓挠',
    MoodSymptom.other => '其他异常',
  };
}

extension EnvironmentSourceDisplay on EnvironmentSource {
  String get label => switch (this) {
    EnvironmentSource.manual => '手动测量',
    EnvironmentSource.sensor => '传感器',
    EnvironmentSource.weather => '定位天气',
    EnvironmentSource.other => '其他',
  };
}

String moodLevelLabel(int? level) {
  return switch (level) {
    1 => '很差',
    2 => '较差',
    3 => '正常',
    4 => '不错',
    5 => '很好',
    _ => '未评估',
  };
}

extension MedicationRecordDisplay on MedicationRecord {
  String get displayDetail {
    final parts = <String>[medicationName];
    if (doseValue != null) {
      parts.add(
        '${formatRecordNumber(doseValue)}${doseUnit?.isNotEmpty == true ? doseUnit : ''}',
      );
    } else if (doseUnit?.isNotEmpty == true) {
      parts.add(doseUnit!);
    }
    if (route?.isNotEmpty == true) {
      parts.add(route!);
    }
    parts.add(status.label);
    return parts.join(' · ');
  }
}

extension MoodRecordDisplay on MoodRecord {
  String get displayDetail {
    final parts = <String>[
      if (moodLevel != null) '精神 ${moodLevelLabel(moodLevel)}',
      if (appetiteLevel != null) appetiteLevel!.label,
      if (activityLevel != null) activityLevel!.label,
      for (final symptom in symptoms) symptom.label,
    ];
    return parts.isEmpty ? '状态记录' : parts.join(' · ');
  }
}

extension EnvironmentRecordDisplay on EnvironmentRecord {
  String get displayDetail {
    final parts = <String>[
      if (temperatureC != null)
        '${formatRecordNumber(temperatureC)}℃'
      else
        '温度 —',
      if (humidityPct != null)
        '湿度 ${formatRecordNumber(humidityPct)}%'
      else
        '湿度 —',
    ];
    return parts.join(' · ');
  }
}

extension PhotoRecordDisplay on PhotoRecord {
  String get displayDetail => '照片记录';
}
