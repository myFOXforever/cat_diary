enum MediaOwnerType {
  feeding,
  water,
  litter,
  weight,
  medication,
  mood,
  environment,
  medical,
  photo,
  daily;

  String get databaseValue => name.toUpperCase();

  static MediaOwnerType fromDatabase(String value) {
    return MediaOwnerType.values.firstWhere(
      (type) => type.databaseValue == value.toUpperCase(),
      orElse: () => MediaOwnerType.daily,
    );
  }
}

/// 已复制到应用私有目录、准备写入附件表的图片。
class StoredMedia {
  const StoredMedia({
    required this.relativePath,
    required this.mimeType,
    required this.fileSizeBytes,
  });

  final String relativePath;
  final String mimeType;
  final int fileSizeBytes;
}

class MediaAttachment {
  const MediaAttachment({
    required this.id,
    required this.catId,
    required this.ownerType,
    required this.ownerId,
    required this.relativePath,
    required this.createdAt,
    this.mimeType,
    this.fileSizeBytes,
    this.caption,
  });

  final int id;
  final int catId;
  final MediaOwnerType ownerType;
  final int ownerId;

  /// 相对应用 support 目录的路径，例如 media/2026/12/xxx.jpg。
  final String relativePath;
  final String? mimeType;
  final int? fileSizeBytes;
  final String? caption;
  final DateTime createdAt;
}
