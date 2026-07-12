import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/errors/scanner_exceptions.dart';
import '../../../../core/notifiers/scanner_reset_notifier.dart';
import '../../domain/entities/scanned_receipt.dart';
import '../../domain/usecases/capture_from_camera.dart';
import '../../domain/usecases/pick_from_gallery.dart';
import '../../domain/usecases/scan_receipt.dart';

part 'scanner_event.dart';
part 'scanner_state.dart';

@injectable
class ScannerBloc extends Bloc<ScannerEvent, ScannerState> {
  ScannerBloc(
    this._captureFromCamera,
    this._pickFromGallery,
    this._scanReceipt,
    this._resetNotifier,
  ) : super(const ScannerInitial()) {
    on<CaptureFromCameraRequested>(_onCaptureFromCameraRequested);
    on<PickFromGalleryRequested>(_onPickFromGalleryRequested);
    on<ScanReceiptRequested>(_onScanReceiptRequested);
    on<ScannerResetRequested>(_onResetRequested);
    _resetNotifier.addListener(_onExternalReset);
  }

  final CaptureFromCamera _captureFromCamera;
  final PickFromGallery _pickFromGallery;
  final ScanReceipt _scanReceipt;
  final ScannerResetNotifier _resetNotifier;

  // Bumped on every reset so a slow capture/pick/scan that's still in
  // flight when a reset happens can tell its result is stale and discard
  // it, instead of clobbering the freshly-reset Initial state.
  int _generation = 0;

  void _onExternalReset() => add(const ScannerResetRequested());

  @override
  Future<void> close() {
    _resetNotifier.removeListener(_onExternalReset);
    return super.close();
  }

  void _onResetRequested(ScannerResetRequested event, Emitter<ScannerState> emit) {
    _generation++;
    emit(const ScannerInitial());
  }

  Future<void> _onCaptureFromCameraRequested(
    CaptureFromCameraRequested event,
    Emitter<ScannerState> emit,
  ) async {
    final generation = _generation;
    try {
      final imageFile = await _captureFromCamera();
      if (generation != _generation) return;
      if (imageFile != null) emit(ScannerCapturing(imageFile));
    } on CameraPermissionDeniedException {
      if (generation != _generation) return;
      emit(const ScannerPermissionDenied('Camera'));
    } on ImageTooLargeException {
      if (generation != _generation) return;
      emit(const ScannerError('Image too large. Please use a smaller photo.', null));
    }
  }

  Future<void> _onPickFromGalleryRequested(
    PickFromGalleryRequested event,
    Emitter<ScannerState> emit,
  ) async {
    final generation = _generation;
    try {
      final imageFile = await _pickFromGallery();
      if (generation != _generation) return;
      if (imageFile != null) emit(ScannerCapturing(imageFile));
    } on GalleryPermissionDeniedException {
      if (generation != _generation) return;
      emit(const ScannerPermissionDenied('Photo Library'));
    } on ImageTooLargeException {
      if (generation != _generation) return;
      emit(const ScannerError('Image too large. Please use a smaller photo.', null));
    }
  }

  Future<void> _onScanReceiptRequested(
    ScanReceiptRequested event,
    Emitter<ScannerState> emit,
  ) async {
    final generation = _generation;
    emit(ScannerScanning(event.imageFile));
    try {
      final receipt = await _scanReceipt(event.imageFile);
      if (generation != _generation) return;
      emit(ScannerSuccess(receipt));
    } on NotAReceiptException {
      if (generation != _generation) return;
      emit(ScannerNotAReceipt(event.imageFile));
    } on ReceiptUnclearException {
      if (generation != _generation) return;
      emit(ScannerError(
        'Receipt unclear. Please retake in better lighting.',
        event.imageFile,
      ));
    } on GeminiNotConfiguredException {
      if (generation != _generation) return;
      emit(ScannerError('AI service not configured. Contact support.', event.imageFile));
    } on GeminiRateLimitException {
      if (generation != _generation) return;
      emit(ScannerError('Too many requests. Please wait a moment.', event.imageFile));
    } on GeminiTimeoutException {
      if (generation != _generation) return;
      emit(ScannerError('Request timed out. Check your connection.', event.imageFile));
    } on GeminiException catch (e) {
      if (generation != _generation) return;
      emit(ScannerError(e.message, event.imageFile));
    } on ParseException catch (e) {
      if (generation != _generation) return;
      emit(ScannerError(e.message, event.imageFile));
    } catch (_) {
      if (generation != _generation) return;
      emit(ScannerError('Something went wrong. Please try again.', event.imageFile));
    }
  }
}
