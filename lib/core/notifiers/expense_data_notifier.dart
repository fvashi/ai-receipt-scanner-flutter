import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

/// Fired whenever an expense is saved, deleted, or restored.
///
/// [ExpenseBloc] and [DashboardBloc] are recreated per page, but
/// `StatefulShellRoute.indexedStack` keeps the Dashboard/Expenses tabs (and
/// their existing bloc instances) alive across tab switches. Without this,
/// a bloc built earlier in the session would keep serving its stale
/// in-memory expense list even after a new expense is saved elsewhere,
/// requiring the user to manually pull-to-refresh or restart the app.
@lazySingleton
class ExpenseDataNotifier extends ChangeNotifier {
  void notifyChanged() => notifyListeners();
}
