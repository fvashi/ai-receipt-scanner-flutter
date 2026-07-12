import 'dart:io';
import '../entities/scanned_receipt.dart';

abstract interface class ScannerRepository {
  Future<File?> captureFromCamera();
  Future<File?> pickFromGallery();
  Future<ScannedReceipt> scanReceipt(File imageFile);
}
