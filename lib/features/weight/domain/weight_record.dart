class WeightRecord {
  const WeightRecord({
    required this.id,
    required this.catId,
    required this.weightKg,
    required this.recordedAt,
    required this.createdAt,
    this.note,
  });

  final int id;
  final int catId;
  final double weightKg;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
}

class WeightDraft {
  const WeightDraft({
    required this.weightKg,
    required this.recordedAt,
    this.note,
  });

  final double weightKg;
  final DateTime recordedAt;
  final String? note;
}
