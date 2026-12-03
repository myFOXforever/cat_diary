import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/features/environment/domain/environment_record.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/photo/domain/photo_record.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';

class RangeRecords {
  const RangeRecords({
    required this.range,
    required this.feeding,
    required this.water,
    required this.litter,
    required this.weight,
    required this.medication,
    required this.mood,
    required this.environment,
    required this.photos,
  });

  final DayRange range;
  final List<FeedingRecord> feeding;
  final List<WaterRecord> water;
  final List<LitterRecord> litter;
  final List<WeightRecord> weight;
  final List<MedicationRecord> medication;
  final List<MoodRecord> mood;
  final List<EnvironmentRecord> environment;
  final List<PhotoRecord> photos;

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
