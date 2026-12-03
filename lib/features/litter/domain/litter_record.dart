enum LitterType { urine, stool }

enum LitterAmountLevel { small, normal, large, unknown }

enum LitterConsistency { formed, hard, soft, paste, watery, unknown }

enum LitterAbnormality { blood, mucus, straining, other }

class LitterRecord {
  const LitterRecord({
    required this.id,
    required this.catId,
    required this.litterType,
    required this.abnormalities,
    required this.recordedAt,
    required this.createdAt,
    this.amountLevel,
    this.color,
    this.consistency,
    this.note,
  });

  final int id;
  final int catId;
  final LitterType litterType;
  final LitterAmountLevel? amountLevel;
  final String? color;
  final LitterConsistency? consistency;
  final List<LitterAbnormality> abnormalities;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
}

class LitterDraft {
  const LitterDraft({
    required this.litterType,
    required this.recordedAt,
    this.amountLevel,
    this.color,
    this.consistency,
    this.abnormalities = const <LitterAbnormality>[],
    this.note,
  });

  final LitterType litterType;
  final LitterAmountLevel? amountLevel;
  final String? color;
  final LitterConsistency? consistency;
  final List<LitterAbnormality> abnormalities;
  final DateTime recordedAt;
  final String? note;
}
