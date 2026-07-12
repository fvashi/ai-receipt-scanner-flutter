import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../features/auth/presentation/pages/login_page.dart';
import '../features/dashboard/presentation/pages/dashboard_page.dart';
import '../features/scanner/domain/entities/scanned_receipt.dart';
import '../features/scanner/presentation/pages/scanner_page.dart';
import '../features/scanner/presentation/pages/review_page.dart';
import '../features/expenses/presentation/pages/expense_list_page.dart';
import 'auth_state_notifier.dart';
import 'shell_scaffold.dart';
import 'splash_page.dart';

abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String login = '/login';
  static const String dashboard = '/dashboard';
  static const String scanner = '/scanner';
  static const String review = '/review';
  static const String expenses = '/expenses';
}

GoRouter createRouter(AuthStateNotifier authState) {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    refreshListenable: authState,
    redirect: (BuildContext context, GoRouterState state) {
      final onSplash = state.matchedLocation == AppRoutes.splash;
      if (!authState.isReady) {
        return onSplash ? null : AppRoutes.splash;
      }

      final onLogin = state.matchedLocation == AppRoutes.login;
      if (!authState.isAuthenticated) return onLogin ? null : AppRoutes.login;
      if (onLogin || onSplash) return AppRoutes.dashboard;
      return null;
    },
    routes: [
      GoRoute(
        path: AppRoutes.splash,
        name: 'splash',
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: AppRoutes.login,
        name: 'login',
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: AppRoutes.review,
        name: 'review',
        builder: (context, state) => ReviewPage(receipt: state.extra as ScannedReceipt),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) =>
            ShellScaffold(navigationShell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.dashboard,
                name: 'dashboard',
                builder: (context, state) => const DashboardPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.scanner,
                name: 'scanner',
                builder: (context, state) => const ScannerPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: AppRoutes.expenses,
                name: 'expenses',
                builder: (context, state) => const ExpenseListPage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
