import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

class ScannerPermissionCard extends StatelessWidget {
  const ScannerPermissionCard({super.key, required this.permissionLabel});

  final String permissionLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppRadius.card),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.no_photography_rounded, color: AppColors.warning, size: 24),
          const SizedBox(height: AppSpacing.sm),
          Text(
            '$permissionLabel access needed',
            style: textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            'ReceiptAI needs $permissionLabel access to scan your receipts. '
            'Please enable it in Settings.',
            style: textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: AppSpacing.xs),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: openAppSettings,
              style: TextButton.styleFrom(foregroundColor: AppColors.warning),
              child: const Text('Open Settings'),
            ),
          ),
        ],
      ),
    );
  }
}
