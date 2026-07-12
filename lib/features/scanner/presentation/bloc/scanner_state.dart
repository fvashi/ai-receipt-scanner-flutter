part of 'scanner_bloc.dart';

sealed class ScannerState extends Equatable {
  const ScannerState();
  @override
  List<Object?> get props => [];
}

final class ScannerInitial extends ScannerState {
  const ScannerInitial();
}

final class ScannerCapturing extends ScannerState {
  const ScannerCapturing(this.imageFile);
  final File imageFile;
  @override
  List<Object?> get props => [imageFile.path];
}

final class ScannerScanning extends ScannerState {
  const ScannerScanning(this.imageFile);
  final File imageFile;
  @override
  List<Object?> get props => [imageFile.path];
}

final class ScannerSuccess extends ScannerState {
  const ScannerSuccess(this.receipt);
  final ScannedReceipt receipt;
  @override
  List<Object?> get props => [receipt];
}

final class ScannerError extends ScannerState {
  const ScannerError(this.message, this.imageFile);
  final String message;
  final File? imageFile;
  @override
  List<Object?> get props => [message, imageFile?.path];
}

final class ScannerNotAReceipt extends ScannerState {
  const ScannerNotAReceipt(this.imageFile);
  final File imageFile;
  @override
  List<Object?> get props => [imageFile.path];
}

final class ScannerPermissionDenied extends ScannerState {
  const ScannerPermissionDenied(this.permissionLabel);
  final String permissionLabel;
  @override
  List<Object?> get props => [permissionLabel];
}
