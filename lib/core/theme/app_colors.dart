import 'package:flutter/material.dart';

abstract final class AppColors {
  static const Color primary = Color(0xFF6C63FF);
  static const Color primaryLight = Color(0xFF9D97FF);
  static const Color primaryDark = Color(0xFF3D35CC);
  static const Color surface = Color(0xFFF8F7FF);
  static const Color surfaceCard = Color(0xFFFFFFFF);
  static const Color background = Color(0xFFF3F2FB);
  static const Color error = Color(0xFFE53935);
  static const Color success = Color(0xFF43A047);
  static const Color warning = Color(0xFFFFB020);
  static const Color textPrimary = Color(0xFF1A1A2E);
  static const Color textSecondary = Color(0xFF6B6B8A);
  static const Color textHint = Color(0xFFAAAAAA);
  static const Color divider = Color(0xFFE8E8F0);

  // Category colors
  static const Color categoryFood = Color(0xFFFF6B6B);
  static const Color categoryTransport = Color(0xFF4ECDC4);
  static const Color categoryShopping = Color(0xFFFFE66D);
  static const Color categoryEntertainment = Color(0xFFA78BFA);
  static const Color categoryHealth = Color(0xFF06D6A0);
  static const Color categoryUtilities = Color(0xFF118AB2);
  static const Color categoryOther = Color(0xFFADB5BD);

  static Color categoryColor(String category) => switch (category) {
        'Food' => categoryFood,
        'Transport' => categoryTransport,
        'Shopping' => categoryShopping,
        'Entertainment' => categoryEntertainment,
        'Health' => categoryHealth,
        'Utilities' => categoryUtilities,
        _ => categoryOther,
      };
}
