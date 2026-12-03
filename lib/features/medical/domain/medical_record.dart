class MedicalRecord {
  const MedicalRecord({
    required this.id,
    required this.catId,
    required this.visitAt,
    required this.title,
    required this.createdAt,
    required this.updatedAt,
    this.clinic,
    this.veterinarian,
    this.diagnosis,
    this.treatment,
    this.medicationsText,
    this.followUpAt,
    this.note,
  });

  final int id;
  final int catId;
  final DateTime visitAt;
  final String title;
  final String? clinic;
  final String? veterinarian;
  final String? diagnosis;
  final String? treatment;
  final String? medicationsText;
  final DateTime? followUpAt;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class MedicalRecordDraft {
  const MedicalRecordDraft({
    required this.visitAt,
    required this.title,
    this.clinic,
    this.veterinarian,
    this.diagnosis,
    this.treatment,
    this.medicationsText,
    this.followUpAt,
    this.note,
  });

  final DateTime visitAt;
  final String title;
  final String? clinic;
  final String? veterinarian;
  final String? diagnosis;
  final String? treatment;
  final String? medicationsText;
  final DateTime? followUpAt;
  final String? note;
}
