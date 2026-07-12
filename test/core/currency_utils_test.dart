import 'package:flutter_test/flutter_test.dart';
import 'package:receipt_ai/core/utils/currency_utils.dart';

void main() {
  group('currencySymbolFor', () {
    test('maps known currency codes to their symbols', () {
      expect(currencySymbolFor('INR'), '₹');
      expect(currencySymbolFor('USD'), r'$');
      expect(currencySymbolFor('EUR'), '€');
      expect(currencySymbolFor('GBP'), '£');
      expect(currencySymbolFor('JPY'), '¥');
    });

    test('is case-insensitive', () {
      expect(currencySymbolFor('inr'), '₹');
    });

    test('falls back to the code itself for unknown currencies', () {
      expect(currencySymbolFor('XYZ'), 'XYZ ');
    });
  });

  group('formatAmount', () {
    test('formats with thousands separators and the currency symbol', () {
      expect(formatAmount(4250), '₹4,250');
      expect(formatAmount(1200), '₹1,200');
    });

    test('rounds to whole units', () {
      expect(formatAmount(1037.6), '₹1,038');
      expect(formatAmount(1037.4), '₹1,037');
    });

    test('supports a different currency', () {
      expect(formatAmount(99, currencyCode: 'USD'), r'$99');
    });
  });
}
