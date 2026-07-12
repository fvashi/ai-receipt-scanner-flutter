import 'package:flutter/material.dart';
import '../../../../core/constants/app_constants.dart';

class ExpenseSearchBar extends StatelessWidget {
  const ExpenseSearchBar({super.key, required this.controller, required this.onChanged});

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.sm),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: const InputDecoration(
          hintText: 'Search by merchant...',
          prefixIcon: Icon(Icons.search_rounded),
          isDense: true,
        ),
      ),
    );
  }
}
