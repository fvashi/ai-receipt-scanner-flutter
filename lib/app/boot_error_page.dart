import 'package:flutter/material.dart';
import '../core/constants/app_constants.dart';
import '../core/theme/app_colors.dart';
import '../core/theme/app_theme.dart';

/// Shown when startup fails before the real app can run (e.g. Firebase
/// isn't configured yet). Without this, a thrown [Firebase.initializeApp]
/// error would just halt `main()` silently — the user sees the native
/// Android launch background forever with no indication anything is wrong.
class BootErrorApp extends StatelessWidget {
  const BootErrorApp({super.key, required this.error});

  final Object error;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Builder(
                builder: (context) {
                  final textTheme = Theme.of(context).textTheme;
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline_rounded, size: 64, color: AppColors.error),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        'Setup required',
                        style: textTheme.headlineSmall,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        "ReceiptAI couldn't start because Firebase isn't configured yet. "
                        'See the README setup steps (google-services.json / '
                        'GoogleService-Info.plist).',
                        style: textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      Text(
                        '$error',
                        style: textTheme.bodySmall?.copyWith(color: AppColors.textHint),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
