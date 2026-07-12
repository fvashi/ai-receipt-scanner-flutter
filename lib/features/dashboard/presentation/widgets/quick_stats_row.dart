import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/currency_utils.dart';
import 'stat_card.dart';

class QuickStatsRow extends StatelessWidget {
  const QuickStatsRow({
    super.key,
    required this.receiptCount,
    required this.averageAmount,
    required this.topCategory,
  });

  final int receiptCount;
  final double averageAmount;
  final String? topCategory;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        children: [
          Expanded(child: StatCard(value: '#$receiptCount', label: 'receipts')),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: StatCard(value: formatAmount(averageAmount), label: 'avg')),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: StatCard(value: topCategory ?? '—', label: 'top')),
        ],
      ),
    );
  }
}
