import 'package:cat_diary/core/database/daos/feeding_dao.dart';
import 'package:cat_diary/core/utils/day_range.dart';
import 'package:cat_diary/core/database/daos/environment_dao.dart';
import 'package:cat_diary/core/database/daos/litter_dao.dart';
import 'package:cat_diary/core/database/daos/medication_dao.dart';
import 'package:cat_diary/core/database/daos/mood_dao.dart';
import 'package:cat_diary/core/database/daos/photo_dao.dart';
import 'package:cat_diary/core/database/daos/water_dao.dart';
import 'package:cat_diary/core/database/daos/weight_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/cats/presentation/providers/cat_providers.dart';
import 'package:cat_diary/features/environment/data/drift_environment_repository.dart';
import 'package:cat_diary/features/environment/data/weather_service.dart';
import 'package:cat_diary/features/environment/domain/environment_record.dart';
import 'package:cat_diary/features/environment/domain/environment_repository.dart';
import 'package:cat_diary/features/feeding/data/drift_feeding_repository.dart';
import 'package:cat_diary/features/feeding/domain/feeding_record.dart';
import 'package:cat_diary/features/feeding/domain/feeding_repository.dart';
import 'package:cat_diary/features/litter/data/drift_litter_repository.dart';
import 'package:cat_diary/features/litter/domain/litter_record.dart';
import 'package:cat_diary/features/litter/domain/litter_repository.dart';
import 'package:cat_diary/features/medication/data/drift_medication_repository.dart';
import 'package:cat_diary/features/medication/domain/medication_record.dart';
import 'package:cat_diary/features/medication/domain/medication_repository.dart';
import 'package:cat_diary/features/mood/data/drift_mood_repository.dart';
import 'package:cat_diary/features/mood/domain/mood_record.dart';
import 'package:cat_diary/features/mood/domain/mood_repository.dart';
import 'package:cat_diary/features/photo/data/drift_photo_repository.dart';
import 'package:cat_diary/features/photo/domain/photo_record.dart';
import 'package:cat_diary/features/photo/domain/photo_repository.dart';
import 'package:cat_diary/features/records/domain/day_records.dart';
import 'package:cat_diary/features/records/domain/range_records.dart';
import 'package:cat_diary/features/records/presentation/record_display.dart';
import 'package:cat_diary/features/water/data/drift_water_repository.dart';
import 'package:cat_diary/features/water/domain/water_record.dart';
import 'package:cat_diary/features/water/domain/water_repository.dart';
import 'package:cat_diary/features/weight/data/drift_weight_repository.dart';
import 'package:cat_diary/features/weight/domain/weight_record.dart';
import 'package:cat_diary/features/weight/domain/weight_repository.dart';
import 'package:cat_diary/shared/providers/selected_date_provider.dart';
import 'package:cat_diary/shared/providers/ui_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final feedingRepositoryProvider = Provider<FeedingRepository>((ref) {
  return DriftFeedingRepository(FeedingDao(ref.watch(appDatabaseProvider)));
});

final waterRepositoryProvider = Provider<WaterRepository>((ref) {
  return DriftWaterRepository(WaterDao(ref.watch(appDatabaseProvider)));
});

final litterRepositoryProvider = Provider<LitterRepository>((ref) {
  return DriftLitterRepository(LitterDao(ref.watch(appDatabaseProvider)));
});

final weightRepositoryProvider = Provider<WeightRepository>((ref) {
  return DriftWeightRepository(WeightDao(ref.watch(appDatabaseProvider)));
});

final medicationRepositoryProvider = Provider<MedicationRepository>((ref) {
  return DriftMedicationRepository(
    MedicationDao(ref.watch(appDatabaseProvider)),
  );
});

final moodRepositoryProvider = Provider<MoodRepository>((ref) {
  return DriftMoodRepository(MoodDao(ref.watch(appDatabaseProvider)));
});

final environmentRepositoryProvider = Provider<EnvironmentRepository>((ref) {
  return DriftEnvironmentRepository(
    EnvironmentDao(ref.watch(appDatabaseProvider)),
  );
});

final photoRepositoryProvider = Provider<PhotoRepository>((ref) {
  return DriftPhotoRepository(PhotoDao(ref.watch(appDatabaseProvider)));
});

final weatherServiceProvider = Provider<WeatherService>((ref) {
  return OpenMeteoWeatherService();
});

final primaryCatIdProvider = Provider<int?>((ref) {
  return ref.watch(primaryCatProvider).value?.id;
});

final recordPageRangeProvider = Provider<DayRange>((ref) {
  final preset = ref.watch(recordRangePresetProvider);
  final anchor = ref.watch(selectedDateProvider);
  return switch (preset) {
    RecordRangePreset.day => DayRange.day(anchor),
    RecordRangePreset.week => DayRange.lastDays(7, anchor: anchor),
    RecordRangePreset.month => DayRange.lastDays(30, anchor: anchor),
    RecordRangePreset.all => DayRange.all(anchor: DateTime.now()),
  };
});

final feedingRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<FeedingRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<FeedingRecord>>.value(const <FeedingRecord>[]);
      }
      return ref.watch(feedingRepositoryProvider).watchForDay(catId, day);
    });

final waterRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<WaterRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<WaterRecord>>.value(const <WaterRecord>[]);
      }
      return ref.watch(waterRepositoryProvider).watchForDay(catId, day);
    });

final litterRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<LitterRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<LitterRecord>>.value(const <LitterRecord>[]);
      }
      return ref.watch(litterRepositoryProvider).watchForDay(catId, day);
    });

final weightRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<WeightRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<WeightRecord>>.value(const <WeightRecord>[]);
      }
      return ref.watch(weightRepositoryProvider).watchForDay(catId, day);
    });

final medicationRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<MedicationRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<MedicationRecord>>.value(const <MedicationRecord>[]);
      }
      return ref.watch(medicationRepositoryProvider).watchForDay(catId, day);
    });

final moodRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<MoodRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<MoodRecord>>.value(const <MoodRecord>[]);
      }
      return ref.watch(moodRepositoryProvider).watchForDay(catId, day);
    });

final environmentRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<EnvironmentRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<EnvironmentRecord>>.value(
          const <EnvironmentRecord>[],
        );
      }
      return ref.watch(environmentRepositoryProvider).watchForDay(catId, day);
    });

final photoRecordsForDayProvider = StreamProvider.autoDispose
    .family<List<PhotoRecord>, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<PhotoRecord>>.value(const <PhotoRecord>[]);
      }
      return ref.watch(photoRepositoryProvider).watchForDay(catId, day);
    });

final latestWeightForDayProvider = StreamProvider.autoDispose
    .family<WeightRecord?, DateTime>((ref, day) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<WeightRecord?>.value(null);
      }
      return ref.watch(weightRepositoryProvider).watchLatestUpTo(catId, day);
    });

final feedingRecordByIdProvider = FutureProvider.autoDispose
    .family<FeedingRecord?, int>((ref, id) {
      return ref.watch(feedingRepositoryProvider).getById(id);
    });

final waterRecordByIdProvider = FutureProvider.autoDispose
    .family<WaterRecord?, int>((ref, id) {
      return ref.watch(waterRepositoryProvider).getById(id);
    });

final litterRecordByIdProvider = FutureProvider.autoDispose
    .family<LitterRecord?, int>((ref, id) {
      return ref.watch(litterRepositoryProvider).getById(id);
    });

final weightRecordByIdProvider = FutureProvider.autoDispose
    .family<WeightRecord?, int>((ref, id) {
      return ref.watch(weightRepositoryProvider).getById(id);
    });

final medicationRecordByIdProvider = FutureProvider.autoDispose
    .family<MedicationRecord?, int>((ref, id) {
      return ref.watch(medicationRepositoryProvider).getById(id);
    });

final moodRecordByIdProvider = FutureProvider.autoDispose
    .family<MoodRecord?, int>((ref, id) {
      return ref.watch(moodRepositoryProvider).getById(id);
    });

final environmentRecordByIdProvider = FutureProvider.autoDispose
    .family<EnvironmentRecord?, int>((ref, id) {
      return ref.watch(environmentRepositoryProvider).getById(id);
    });

final photoRecordByIdProvider = FutureProvider.autoDispose
    .family<PhotoRecord?, int>((ref, id) {
      return ref.watch(photoRepositoryProvider).getById(id);
    });

final dayRecordsProvider = Provider.autoDispose
    .family<AsyncValue<DayRecords>, DateTime>((ref, day) {
      final feeding = ref.watch(feedingRecordsForDayProvider(day));
      final water = ref.watch(waterRecordsForDayProvider(day));
      final litter = ref.watch(litterRecordsForDayProvider(day));
      final weight = ref.watch(weightRecordsForDayProvider(day));
      final medication = ref.watch(medicationRecordsForDayProvider(day));
      final mood = ref.watch(moodRecordsForDayProvider(day));
      final environment = ref.watch(environmentRecordsForDayProvider(day));
      final photos = ref.watch(photoRecordsForDayProvider(day));
      final latestWeight = ref.watch(latestWeightForDayProvider(day));

      final dependencies = <AsyncValue<Object?>>[
        feeding,
        water,
        litter,
        weight,
        medication,
        mood,
        environment,
        photos,
        latestWeight,
      ];

      AsyncValue<Object?>? failure;
      for (final value in dependencies) {
        if (value.hasError) {
          failure = value;
          break;
        }
      }
      if (failure != null) {
        return AsyncError<DayRecords>(
          failure.error!,
          failure.stackTrace ?? StackTrace.current,
        );
      }
      if (dependencies.any((value) => !value.hasValue)) {
        return const AsyncLoading<DayRecords>();
      }

      return AsyncData<DayRecords>(
        DayRecords(
          day: day,
          feeding: feeding.value ?? const <FeedingRecord>[],
          water: water.value ?? const <WaterRecord>[],
          litter: litter.value ?? const <LitterRecord>[],
          weight: weight.value ?? const <WeightRecord>[],
          medication: medication.value ?? const <MedicationRecord>[],
          mood: mood.value ?? const <MoodRecord>[],
          environment: environment.value ?? const <EnvironmentRecord>[],
          photos: photos.value ?? const <PhotoRecord>[],
          latestWeight: latestWeight.value,
        ),
      );
    });

final feedingRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<FeedingRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<FeedingRecord>>.value(const <FeedingRecord>[]);
      }
      return ref.watch(feedingRepositoryProvider).watchRange(catId, range);
    });

final waterRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<WaterRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<WaterRecord>>.value(const <WaterRecord>[]);
      }
      return ref.watch(waterRepositoryProvider).watchRange(catId, range);
    });

final litterRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<LitterRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<LitterRecord>>.value(const <LitterRecord>[]);
      }
      return ref.watch(litterRepositoryProvider).watchRange(catId, range);
    });

final weightRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<WeightRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<WeightRecord>>.value(const <WeightRecord>[]);
      }
      return ref.watch(weightRepositoryProvider).watchRange(catId, range);
    });

final medicationRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<MedicationRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<MedicationRecord>>.value(const <MedicationRecord>[]);
      }
      return ref.watch(medicationRepositoryProvider).watchRange(catId, range);
    });

final moodRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<MoodRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<MoodRecord>>.value(const <MoodRecord>[]);
      }
      return ref.watch(moodRepositoryProvider).watchRange(catId, range);
    });

final environmentRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<EnvironmentRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<EnvironmentRecord>>.value(
          const <EnvironmentRecord>[],
        );
      }
      return ref.watch(environmentRepositoryProvider).watchRange(catId, range);
    });

final photoRecordsInRangeProvider = StreamProvider.autoDispose
    .family<List<PhotoRecord>, DayRange>((ref, range) {
      final catId = ref.watch(primaryCatIdProvider);
      if (catId == null) {
        return Stream<List<PhotoRecord>>.value(const <PhotoRecord>[]);
      }
      return ref.watch(photoRepositoryProvider).watchRange(catId, range);
    });

final rangeRecordsProvider = Provider.autoDispose
    .family<AsyncValue<RangeRecords>, DayRange>((ref, range) {
      final feeding = ref.watch(feedingRecordsInRangeProvider(range));
      final water = ref.watch(waterRecordsInRangeProvider(range));
      final litter = ref.watch(litterRecordsInRangeProvider(range));
      final weight = ref.watch(weightRecordsInRangeProvider(range));
      final medication = ref.watch(medicationRecordsInRangeProvider(range));
      final mood = ref.watch(moodRecordsInRangeProvider(range));
      final environment = ref.watch(environmentRecordsInRangeProvider(range));
      final photos = ref.watch(photoRecordsInRangeProvider(range));

      final dependencies = <AsyncValue<Object?>>[
        feeding,
        water,
        litter,
        weight,
        medication,
        mood,
        environment,
        photos,
      ];

      AsyncValue<Object?>? failure;
      for (final value in dependencies) {
        if (value.hasError) {
          failure = value;
          break;
        }
      }
      if (failure != null) {
        return AsyncError<RangeRecords>(
          failure.error!,
          failure.stackTrace ?? StackTrace.current,
        );
      }
      if (dependencies.any((value) => !value.hasValue)) {
        return const AsyncLoading<RangeRecords>();
      }

      return AsyncData<RangeRecords>(
        RangeRecords(
          range: range,
          feeding: feeding.value ?? const <FeedingRecord>[],
          water: water.value ?? const <WaterRecord>[],
          litter: litter.value ?? const <LitterRecord>[],
          weight: weight.value ?? const <WeightRecord>[],
          medication: medication.value ?? const <MedicationRecord>[],
          mood: mood.value ?? const <MoodRecord>[],
          environment: environment.value ?? const <EnvironmentRecord>[],
          photos: photos.value ?? const <PhotoRecord>[],
        ),
      );
    });

final rangeTimelineProvider = Provider.autoDispose
    .family<AsyncValue<List<RecordTimelineEntry>>, DayRange>((ref, range) {
      return ref
          .watch(rangeRecordsProvider(range))
          .whenData(
            (data) => buildTimelineEntriesFromLists(
              feeding: data.feeding,
              water: data.water,
              litter: data.litter,
              weight: data.weight,
              medication: data.medication,
              mood: data.mood,
              environment: data.environment,
              photos: data.photos,
            ),
          );
    });

final daySummaryProvider = Provider.autoDispose
    .family<AsyncValue<DaySummary>, DateTime>((ref, day) {
      return ref
          .watch(dayRecordsProvider(day))
          .whenData(DaySummary.fromDayRecords);
    });

final dayTimelineProvider = Provider.autoDispose
    .family<AsyncValue<List<RecordTimelineEntry>>, DateTime>((ref, day) {
      return ref.watch(dayRecordsProvider(day)).whenData(buildTimelineEntries);
    });
