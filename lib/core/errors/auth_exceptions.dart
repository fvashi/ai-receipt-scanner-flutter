sealed class AuthException implements Exception {
  const AuthException();
}

final class SignInCancelledException extends AuthException {
  const SignInCancelledException();
}

final class NoInternetException extends AuthException {
  const NoInternetException();
}

final class SignInFailedException extends AuthException {
  const SignInFailedException();
}

final class ServiceUnavailableException extends AuthException {
  const ServiceUnavailableException();
}
