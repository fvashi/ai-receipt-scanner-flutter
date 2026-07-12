import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

class ConfidenceIndicator extends StatelessWidget {
  const ConfidenceIndicator({super.key, required this.confidence});

  final double confidence;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final (color, label) = switch (confidence) {
      < 0.5 => (AppColors.error, 'Low — please verify carefully'),
      < 0.75 => (AppColors.warning, 'Medium — check key fields'),
      _ => (AppColors.success, 'High — looks accurate'),
    };
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: confidence.clamp(0, 1),
              minHeight: 8,
              color: color,
              backgroundColor: AppColors.divider,
            ),
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Text(
          label,
          style: textTheme.bodySmall?.copyWith(color: color, fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
