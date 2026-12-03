class PhotoRecord {
  const PhotoRecord({
    required this.id,
    required this.catId,
    required this.recordedAt,
    required this.createdAt,
    required this.updatedAt,
    this.note,
  });

  final int id;
  final int catId;
  final DateTime recordedAt;
  final String? note;
  final DateTime createdAt;
  final DateTime updatedAt;
}

class PhotoRecordDraft {
  const PhotoRecordDraft({required this.recordedAt, this.note});

  final DateTime recordedAt;
  final String? note;
}
