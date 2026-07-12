import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';

/// Shown only for the brief window before the first Firebase auth-state
/// event arrives, so the router never has to guess (and flash) between
/// the login page and the dashboard.
class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.primary,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.receipt_long_rounded, color: Colors.white, size: 64),
            SizedBox(height: AppSpacing.xl),
            CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}
