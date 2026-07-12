import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

class ScannerErrorCard extends StatelessWidget {
  const ScannerErrorCard({
    super.key,
    required this.message,
    required this.onTryAgain,
    required this.onScanDifferentPhoto,
  });

  final String message;
  final VoidCallback onTryAgain;
  final VoidCallback onScanDifferentPhoto;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.error.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.error_outline_rounded, color: AppColors.error, size: 24),
          const SizedBox(height: AppSpacing.sm),
          Text(message, style: textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              TextButton(
                onPressed: onTryAgain,
                style: TextButton.styleFrom(foregroundColor: AppColors.error),
                child: const Text('Try again'),
              ),
              TextButton(
                onPressed: onScanDifferentPhoto,
                style: TextButton.styleFrom(foregroundColor: AppColors.textSecondary),
                child: const Text('Scan a different photo'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
