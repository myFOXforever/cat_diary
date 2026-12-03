enum WaterSource { direct, wetFood, other }

class WaterRecord {
  const WaterRecord({
    required this.id,
    required this.catId,
    required this.source,
    required this.measured,
    required this.recordedAt,
    required this.createdAt,
    this.amountMl,
    this.note,
  });

  final int id;
  final int catId;
  final double? amountMl;
  final WaterSource source;

  /// 只有 measured = true 的主动饮水才进入主动饮水统计。
  final bool measured;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
}

class WaterDraft {
  const WaterDraft({
    required this.source,
    required this.measured,
    required this.recordedAt,
    this.amountMl,
    this.note,
  });

  final double? amountMl;
  final WaterSource source;
  final bool measured;
  final DateTime recordedAt;
  final String? note;
}
