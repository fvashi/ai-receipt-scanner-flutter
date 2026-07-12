import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

abstract final class AppSnackBar {
  static void success(BuildContext context, String message) =>
      _show(context, message: message, backgroundColor: AppColors.success);

  static void error(BuildContext context, String message) =>
      _show(context, message: message, backgroundColor: AppColors.error);

  static void info(
    BuildContext context,
    String message, {
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
  }) =>
      _show(
        context,
        message: message,
        backgroundColor: AppColors.textPrimary,
        action: action,
        duration: duration,
      );

  static void _show(
    BuildContext context, {
    required String message,
    required Color backgroundColor,
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: Colors.white),
        ),
        backgroundColor: backgroundColor,
        duration: duration,
        action: action,
      ),
    );
  }
}
