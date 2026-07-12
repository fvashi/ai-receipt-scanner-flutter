import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import '../features/auth/domain/entities/auth_user.dart';
import '../features/auth/domain/repositories/auth_repository.dart';

/// Bridges [AuthRepository.authStateChanges] to a [ChangeNotifier] so
/// GoRouter can react to sign-in/sign-out/token-invalidation in real time
/// via `refreshListenable`, instead of a static placeholder flag.
@lazySingleton
class AuthStateNotifier extends ChangeNotifier {
  AuthStateNotifier(this._repository) {
    _subscription = _repository.authStateChanges.listen(
      (user) => _markReady(user),
      // Firebase unreachable — fail safe to "signed out" rather than
      // leaving the splash screen waiting forever.
      onError: (_) => _markReady(null),
    );
    // Defensive belt-and-braces: if the stream neither emits nor errors at
    // all, don't trust it to ever resolve.
    _fallbackTimer = Timer(const Duration(seconds: 8), () => _markReady(null));
  }

  final AuthRepository _repository;
  late final StreamSubscription<AuthUser?> _subscription;
  Timer? _fallbackTimer;

  AuthUser? _user;
  bool _isReady = false;

  /// True once the first auth-state event (or the fallback timeout) has
  /// resolved, i.e. we know for certain whether a user is signed in. Before
  /// this, the real answer is unknown and the app should show a splash
  /// screen rather than guess (which previously caused a login/dashboard
  /// flash).
  bool get isReady => _isReady;

  bool get isAuthenticated => _user != null;

  AuthUser? get user => _user;

  void _markReady(AuthUser? user) {
    _fallbackTimer?.cancel();
    _user = user;
    _isReady = true;
    notifyListeners();
  }

  @override
  void dispose() {
    _fallbackTimer?.cancel();
    unawaited(_subscription.cancel());
    super.dispose();
  }
}
