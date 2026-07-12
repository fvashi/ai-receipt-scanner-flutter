part of 'scanner_bloc.dart';

sealed class ScannerEvent extends Equatable {
  const ScannerEvent();
  @override
  List<Object?> get props => [];
}

final class CaptureFromCameraRequested extends ScannerEvent {
  const CaptureFromCameraRequested();
}

final class PickFromGalleryRequested extends ScannerEvent {
  const PickFromGalleryRequested();
}

final class ScanReceiptRequested extends ScannerEvent {
  const ScanReceiptRequested(this.imageFile);
  final File imageFile;
  @override
  List<Object?> get props => [imageFile.path];
}

/// Fired by the "Scan a different photo" action and whenever the user taps
/// the Scan tab in the bottom nav (via [ScannerResetNotifier]).
final class ScannerResetRequested extends ScannerEvent {
  const ScannerResetRequested();
}
