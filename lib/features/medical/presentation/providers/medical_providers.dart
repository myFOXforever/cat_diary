import 'package:cat_diary/core/database/daos/medical_dao.dart';
import 'package:cat_diary/core/database/database_providers.dart';
import 'package:cat_diary/features/medical/data/drift_medical_repository.dart';
import 'package:cat_diary/features/medical/data/nearby_hospital_service.dart';
import 'package:cat_diary/features/medical/domain/medical_record.dart';
import 'package:cat_diary/features/medical/domain/medical_repository.dart';
import 'package:cat_diary/features/records/presentation/providers/record_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final medicalRepositoryProvider = Provider<MedicalRepository>((ref) {
  return DriftMedicalRepository(MedicalDao(ref.watch(appDatabaseProvider)));
});

final nearbyHospitalServiceProvider = Provider<NearbyHospitalService>((ref) {
  return OverpassNearbyHospitalService();
});

final medicalRecordsProvider = StreamProvider<List<MedicalRecord>>((ref) {
  final catId = ref.watch(primaryCatIdProvider);
  if (catId == null) {
    return Stream<List<MedicalRecord>>.value(const <MedicalRecord>[]);
  }
  return ref.watch(medicalRepositoryProvider).watchAll(catId);
});
