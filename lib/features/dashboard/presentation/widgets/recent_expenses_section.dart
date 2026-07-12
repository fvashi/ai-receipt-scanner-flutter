import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../expenses/domain/entities/expense.dart';
import '../../../expenses/presentation/widgets/expense_card.dart';

class RecentExpensesSection extends StatelessWidget {
  const RecentExpensesSection({super.key, required this.expenses, required this.onSeeAll});

  final List<Expense> expenses;
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(AppSpacing.lg, 0, AppSpacing.lg, AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Recent expenses', style: textTheme.titleMedium),
              TextButton(onPressed: onSeeAll, child: const Text('See all')),
            ],
          ),
          for (final expense in expenses) ExpenseCard(expense: expense, compact: true),
        ],
      ),
    );
  }
}
