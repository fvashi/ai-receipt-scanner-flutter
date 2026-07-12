import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_utils.dart';

class HeroTotalCard extends StatelessWidget {
  const HeroTotalCard({super.key, required this.totalThisMonth, required this.difference});

  final double totalThisMonth;
  final double difference;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final spentLess = difference <= 0;
    final comparisonColor = spentLess ? AppColors.success : AppColors.error;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -AppSpacing.lg,
            top: 0,
            bottom: 0,
            child: Center(
              child: Icon(
                Icons.receipt_long_rounded,
                size: 128,
                color: Colors.white.withValues(alpha: 0.15),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Total this month',
                style: textTheme.bodyMedium?.copyWith(color: Colors.white.withValues(alpha: 0.7)),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                formatAmount(totalThisMonth),
                style: textTheme.displayLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Icon(
                    spentLess ? Icons.arrow_downward_rounded : Icons.arrow_upward_rounded,
                    color: comparisonColor,
                    size: 16,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                  Text(
                    '${formatAmount(difference.abs())} vs last month',
                    style: textTheme.bodySmall?.copyWith(
                      color: comparisonColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
