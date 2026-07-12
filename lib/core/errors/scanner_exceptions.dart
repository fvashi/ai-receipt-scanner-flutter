sealed class ScannerException implements Exception {
  const ScannerException();
}

final class GeminiException extends ScannerException {
  const GeminiException([this.message = 'Could not reach the AI service. Please try again.']);
  final String message;
}

final class GeminiNotConfiguredException extends ScannerException {
  const GeminiNotConfiguredException();
}

final class GeminiRateLimitException extends ScannerException {
  const GeminiRateLimitException();
}

final class GeminiTimeoutException extends ScannerException {
  const GeminiTimeoutException();
}

final class ParseException extends ScannerException {
  const ParseException([this.message = 'Could not read AI response. Please try again.']);
  final String message;
}

final class NotAReceiptException extends ScannerException {
  const NotAReceiptException();
}

final class ReceiptUnclearException extends ScannerException {
  const ReceiptUnclearException();
}

final class ImageTooLargeException extends ScannerException {
  const ImageTooLargeException();
}

final class CameraPermissionDeniedException extends ScannerException {
  const CameraPermissionDeniedException();
}

final class GalleryPermissionDeniedException extends ScannerException {
  const GalleryPermissionDeniedException();
}
