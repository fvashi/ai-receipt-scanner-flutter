import 'dart:io';
import 'package:injectable/injectable.dart';
import '../../domain/entities/scanned_receipt.dart';
import '../../domain/repositories/scanner_repository.dart';
import '../datasources/gemini_datasource.dart';
import '../datasources/image_picker_datasource.dart';

@LazySingleton(as: ScannerRepository)
class ScannerRepositoryImpl implements ScannerRepository {
  ScannerRepositoryImpl(this._imagePickerDataSource, this._geminiDatasource);

  final ImagePickerDataSource _imagePickerDataSource;
  final GeminiDatasource _geminiDatasource;

  @override
  Future<File?> captureFromCamera() => _imagePickerDataSource.captureFromCamera();

  @override
  Future<File?> pickFromGallery() => _imagePickerDataSource.pickFromGallery();

  @override
  Future<ScannedReceipt> scanReceipt(File imageFile) =>
      _geminiDatasource.scanReceipt(imageFile);
}
