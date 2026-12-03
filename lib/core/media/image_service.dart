import 'package:image_picker/image_picker.dart';

/// 图片选择与压缩。
///
/// 压缩由 image_picker 的平台实现完成（尺寸和 JPEG 质量），
/// 选择后仍由 [MediaStorage] 复制到应用私有目录。
class ImageService {
  ImageService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  Future<List<XFile>> pickCompressedImages() {
    return _picker.pickMultiImage(
      imageQuality: 82,
      maxWidth: 1600,
      maxHeight: 1600,
      limit: 9,
    );
  }

  /// 选择单张图片，用于猫咪头像等场景。
  Future<XFile?> pickCompressedImage() {
    return _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 82,
      maxWidth: 1600,
      maxHeight: 1600,
    );
  }
}
