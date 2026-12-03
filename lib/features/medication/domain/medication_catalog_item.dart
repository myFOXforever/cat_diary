class MedicationCatalogItem {
  const MedicationCatalogItem({
    required this.id,
    required this.catId,
    required this.name,
    required this.createdAt,
    this.strength,
    this.defaultDose,
    this.route,
    this.instructions,
    this.prescribingVet,
  });

  final int id;
  final int catId;
  final String name;
  final String? strength;
  final String? defaultDose;
  final String? route;
  final String? instructions;
  final String? prescribingVet;
  final DateTime createdAt;
}

class MedicationCatalogDraft {
  const MedicationCatalogDraft({
    required this.name,
    this.strength,
    this.defaultDose,
    this.route,
    this.instructions,
    this.prescribingVet,
  });

  final String name;
  final String? strength;
  final String? defaultDose;
  final String? route;
  final String? instructions;
  final String? prescribingVet;
}
