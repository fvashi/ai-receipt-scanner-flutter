import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';

class CategoryChipList extends StatelessWidget {
  const CategoryChipList({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final String selected;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final category in ExpenseCategories.all)
          ChoiceChip(
            label: Text(category),
            selected: category == selected,
            showCheckmark: true,
            checkmarkColor: Colors.white,
            onSelected: (_) => onSelected(category),
            backgroundColor: Colors.white,
            selectedColor: AppColors.primary,
            labelStyle: textTheme.bodyMedium?.copyWith(
              color: category == selected ? Colors.white : AppColors.textSecondary,
              fontWeight: category == selected ? FontWeight.w600 : FontWeight.normal,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.chip),
              side: BorderSide(
                color: category == selected ? AppColors.primary : AppColors.divider,
              ),
            ),
          ),
      ],
    );
  }
}
