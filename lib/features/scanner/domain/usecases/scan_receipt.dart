import 'dart:io';
import 'package:injectable/injectable.dart';
import '../entities/scanned_receipt.dart';
import '../repositories/scanner_repository.dart';

@injectable
class ScanReceipt {
  const ScanReceipt(this._repository);
  final ScannerRepository _repository;

  Future<ScannedReceipt> call(File imageFile) =>
      _repository.scanReceipt(imageFile);
}
