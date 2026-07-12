import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class ValuePropRow extends StatelessWidget {
  const ValuePropRow({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final onSurface = Colors.white.withValues(alpha: 0.8);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '✦',
            style: textTheme.bodyMedium?.copyWith(fontSize: 18, color: onSurface),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              text,
              style: textTheme.bodyMedium?.copyWith(color: onSurface),
            ),
          ),
        ],
      ),
    );
  }
}
