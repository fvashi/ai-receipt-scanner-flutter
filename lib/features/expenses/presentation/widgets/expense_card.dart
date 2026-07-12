import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_utils.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/expense.dart';
import 'category_icon.dart';

class ExpenseCard extends StatelessWidget {
  const ExpenseCard({
    super.key,
    required this.expense,
    this.onDismissed,
    this.compact = false,
  });

  final Expense expense;
  final VoidCallback? onDismissed;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final content = _ExpenseCardContent(expense: expense, compact: compact);

    if (compact) {
      return content;
    }

    return Dismissible(
      key: ValueKey(expense.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onDismissed?.call(),
      background: Container(
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        child: const Icon(Icons.delete_rounded, color: Colors.white),
      ),
      child: content,
    );
  }
}

class _ExpenseCardContent extends StatelessWidget {
  const _ExpenseCardContent({required this.expense, required this.compact});

  final Expense expense;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final categoryColor = AppColors.categoryColor(expense.category);

    final row = Row(
      children: [
        CategoryIcon(category: expense.category, size: compact ? 40 : 44),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(expense.merchant, style: textTheme.titleMedium),
                Text(
                  DateFormat('d MMM yyyy').format(expense.date),
                  style: textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              formatAmount(expense.amount),
              style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            Text(expense.category, style: textTheme.bodySmall?.copyWith(color: categoryColor)),
          ],
        ),
      ],
    );

    if (compact) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        child: row,
      );
    }

    return AppCard(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.md),
        child: row,
      ),
    );
  }
}
