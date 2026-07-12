import 'package:flutter_test/flutter_test.dart';
import 'package:receipt_ai/core/theme/app_colors.dart';

void main() {
  group('AppColors.categoryColor', () {
    test('maps every known category to a distinct color', () {
      final categories = [
        'Food',
        'Transport',
        'Shopping',
        'Entertainment',
        'Health',
        'Utilities',
      ];
      final colors = categories.map(AppColors.categoryColor).toSet();

      expect(colors, hasLength(categories.length), reason: 'colors should not collide');
    });

    test('maps "Other" to categoryOther', () {
      expect(AppColors.categoryColor('Other'), AppColors.categoryOther);
    });

    test('falls back to categoryOther for an unrecognized category', () {
      expect(AppColors.categoryColor('Something made up'), AppColors.categoryOther);
    });
  });
}
