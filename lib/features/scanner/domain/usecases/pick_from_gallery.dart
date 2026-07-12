import 'dart:io';
import 'package:injectable/injectable.dart';
import '../repositories/scanner_repository.dart';

@injectable
class PickFromGallery {
  const PickFromGallery(this._repository);
  final ScannerRepository _repository;

  Future<File?> call() => _repository.pickFromGallery();
}
