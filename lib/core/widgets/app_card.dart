import 'package:flutter/material.dart';
import '../constants/app_constants.dart';
import '../theme/app_colors.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.margin = EdgeInsets.zero,
    this.bordered = true,
  });

  final Widget child;
  final EdgeInsetsGeometry margin;
  final bool bordered;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: margin,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.card),
        side: bordered ? const BorderSide(color: AppColors.divider) : BorderSide.none,
      ),
      child: child,
    );
  }
}
