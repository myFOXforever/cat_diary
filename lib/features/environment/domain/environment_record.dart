enum EnvironmentSource { manual, sensor, weather, other }

class EnvironmentRecord {
  const EnvironmentRecord({
    required this.id,
    required this.catId,
    required this.source,
    required this.recordedAt,
    required this.createdAt,
    this.temperatureC,
    this.humidityPct,
    this.note,
  });

  final int id;
  final int catId;
  final double? temperatureC;
  final double? humidityPct;
  final EnvironmentSource source;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
}

class EnvironmentDraft {
  const EnvironmentDraft({
    required this.source,
    required this.recordedAt,
    this.temperatureC,
    this.humidityPct,
    this.note,
  });

  final double? temperatureC;
  final double? humidityPct;
  final EnvironmentSource source;
  final DateTime recordedAt;
  final String? note;
}
