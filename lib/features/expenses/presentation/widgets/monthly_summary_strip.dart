import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_utils.dart';

class MonthlySummaryStrip extends StatelessWidget {
  const MonthlySummaryStrip({
    super.key,
    required this.totalAmount,
    required this.receiptCount,
    required this.topCategory,
  });

  final double totalAmount;
  final int receiptCount;
  final String? topCategory;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.primary.withValues(alpha: 0.1),
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
      child: Row(
        children: [
          Expanded(
            child: _SummarySection(
              value: formatAmount(totalAmount),
              label: 'this month',
              valueColor: AppColors.primary,
            ),
          ),
          const _VerticalDivider(),
          Expanded(
            child: _SummarySection(
              value: '$receiptCount',
              label: 'receipts',
              valueColor: AppColors.textPrimary,
            ),
          ),
          const _VerticalDivider(),
          Expanded(
            child: _SummarySection(
              value: topCategory ?? '—',
              label: 'most spent',
              valueColor: topCategory != null
                  ? AppColors.categoryColor(topCategory!)
                  : AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _VerticalDivider extends StatelessWidget {
  const _VerticalDivider();

  @override
  Widget build(BuildContext context) {
    return Container(width: 1, height: 32, color: AppColors.divider);
  }
}

class _SummarySection extends StatelessWidget {
  const _SummarySection({
    required this.value,
    required this.label,
    required this.valueColor,
  });

  final String value;
  final String label;
  final Color valueColor;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Column(
      children: [
        Text(
          value,
          style: textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: valueColor),
        ),
        Text(label, style: textTheme.bodySmall?.copyWith(color: AppColors.textSecondary)),
      ],
    );
  }
}
