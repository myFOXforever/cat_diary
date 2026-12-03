enum MedicationStatus { done, skipped, pending }

class MedicationRecord {
  const MedicationRecord({
    required this.id,
    required this.catId,
    required this.medicationName,
    required this.status,
    required this.recordedAt,
    required this.createdAt,
    this.medicationId,
    this.doseValue,
    this.doseUnit,
    this.route,
    this.note,
  });

  final int id;
  final int catId;
  final int? medicationId;
  final String medicationName;
  final double? doseValue;
  final String? doseUnit;
  final String? route;
  final MedicationStatus status;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
}

class MedicationDraft {
  const MedicationDraft({
    required this.medicationName,
    required this.status,
    required this.recordedAt,
    this.medicationId,
    this.doseValue,
    this.doseUnit,
    this.route,
    this.note,
  });

  final String medicationName;
  final int? medicationId;
  final double? doseValue;
  final String? doseUnit;
  final String? route;
  final MedicationStatus status;
  final DateTime recordedAt;
  final String? note;
}
