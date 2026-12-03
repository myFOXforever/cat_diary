import 'package:cat_diary/features/environment/domain/environment_record.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/photo/domain/photo_record.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';

/// 某个本地日期的四类核心记录快照。
class DayRecords {
  const DayRecords({
    required this.day,
    required this.feeding,
    required this.water,
    required this.litter,
    required this.weight,
    this.medication = const <MedicationRecord>[],
    this.mood = const <MoodRecord>[],
    this.environment = const <EnvironmentRecord>[],
    this.photos = const <PhotoRecord>[],
    this.latestWeight,
  });

  final DateTime day;
  final List<FeedingRecord> feeding;
  final List<WaterRecord> water;
  final List<LitterRecord> litter;
  final List<WeightRecord> weight;
  final List<MedicationRecord> medication;
  final List<MoodRecord> mood;
  final List<EnvironmentRecord> environment;
  final List<PhotoRecord> photos;

  /// 截止到当天结束前的最近一次称重。
  final WeightRecord? latestWeight;

  bool get isEmpty =>
      feeding.isEmpty &&
      water.isEmpty &&
      litter.isEmpty &&
      weight.isEmpty &&
      medication.isEmpty &&
      mood.isEmpty &&
      environment.isEmpty &&
      photos.isEmpty;
}

/// 首页摘要。null 表示“没有可用数据”，不能显示成 0。
class DaySummary {
  const DaySummary({
    this.dryFoodOfferedG,
    this.directWaterMl,
    this.urineCount,
    this.stoolCount,
    this.latestWeightKg,
  });

  factory DaySummary.fromDayRecords(DayRecords data) {
    final offered = _sumOrNull(
      data.feeding
          .where((record) => record.foodType == FoodType.dryFood)
          .map((record) => record.offeredG),
    );
    final water = _sumOrNull(
      data.water
          .where(
            (record) => record.source == WaterSource.direct && record.measured,
          )
          .map((record) => record.amountMl),
    );

    int? urineCount;
    int? stoolCount;
    if (data.litter.isNotEmpty) {
      urineCount = data.litter
          .where((record) => record.litterType == LitterType.urine)
          .length;
      stoolCount = data.litter
          .where((record) => record.litterType == LitterType.stool)
          .length;
    }

    return DaySummary(
      dryFoodOfferedG: offered,
      directWaterMl: water,
      urineCount: urineCount,
      stoolCount: stoolCount,
      latestWeightKg: data.latestWeight?.weightKg,
    );
  }

  final double? dryFoodOfferedG;
  final double? directWaterMl;
  final int? urineCount;
  final int? stoolCount;
  final double? latestWeightKg;

  bool get hasLitterCounts => urineCount != null && stoolCount != null;

  static double? _sumOrNull(Iterable<double?> values) {
    var hasValue = false;
    var sum = 0.0;
    for (final value in values) {
      if (value != null) {
        hasValue = true;
        sum += value;
      }
    }
    return hasValue ? sum : null;
  }
}
