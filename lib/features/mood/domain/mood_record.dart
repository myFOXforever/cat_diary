enum AppetiteLevel { increased, normal, decreased, refused }

enum ActivityLevel { veryActive, active, normal, quiet, low }

enum MoodSymptom { vomiting, diarrhea, sneezing, coughing, itching, other }

class MoodRecord {
  const MoodRecord({
    required this.id,
    required this.catId,
    required this.symptoms,
    required this.recordedAt,
    required this.createdAt,
    this.moodLevel,
    this.appetiteLevel,
    this.activityLevel,
    this.note,
  });

  final int id;
  final int catId;

  /// 1..5；null 表示未评估。
  final int? moodLevel;
  final AppetiteLevel? appetiteLevel;
  final ActivityLevel? activityLevel;
  final List<MoodSymptom> symptoms;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
}

class MoodDraft {
  const MoodDraft({
    required this.recordedAt,
    this.moodLevel,
    this.appetiteLevel,
    this.activityLevel,
    this.symptoms = const <MoodSymptom>[],
    this.note,
  });

  final int? moodLevel;
  final AppetiteLevel? appetiteLevel;
  final ActivityLevel? activityLevel;
  final List<MoodSymptom> symptoms;
  final DateTime recordedAt;
  final String? note;
}
