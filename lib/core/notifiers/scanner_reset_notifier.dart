import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';

/// Fired when the user taps the "Scan" tab in the bottom nav.
///
/// `ScannerPage`'s bloc is kept alive by `StatefulShellRoute.indexedStack`
/// across tab switches, so without this, returning to the Scan tab after an
/// error/success/permission-denied would just keep showing that stale state
/// — the Scan tab is an action shortcut, not a "resume where I left off"
/// screen, so every tap should start fresh.
@lazySingleton
class ScannerResetNotifier extends ChangeNotifier {
  void reset() => notifyListeners();
}
