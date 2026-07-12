import 'dart:io';
import 'package:image_picker/image_picker.dart';
import 'package:injectable/injectable.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/errors/scanner_exceptions.dart';

@injectable
class ImagePickerDataSource {
  const ImagePickerDataSource(this._picker);

  final ImagePicker _picker;

  static const _maxImageBytes = 10 * 1024 * 1024;

  Future<File?> captureFromCamera() async {
    final status = await Permission.camera.request();
    if (!status.isGranted) {
      throw const CameraPermissionDeniedException();
    }
    final xFile = await _picker.pickImage(source: ImageSource.camera);
    if (xFile == null) return null;
    return _validatedFile(xFile);
  }

  Future<File?> pickFromGallery() async {
    final status = await Permission.photos.request();
    if (!status.isGranted) {
      throw const GalleryPermissionDeniedException();
    }
    final xFile = await _picker.pickImage(source: ImageSource.gallery);
    if (xFile == null) return null;
    return _validatedFile(xFile);
  }

  Future<File> _validatedFile(XFile xFile) async {
    final file = File(xFile.path);
    final size = await file.length();
    if (size > _maxImageBytes) {
      throw const ImageTooLargeException();
    }
    return file;
  }
}
