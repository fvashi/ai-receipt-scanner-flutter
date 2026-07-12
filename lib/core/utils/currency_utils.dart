import 'package:intl/intl.dart';

String currencySymbolFor(String currencyCode) => switch (currencyCode.toUpperCase()) {
      'INR' => '₹',
      'USD' => '\$',
      'EUR' => '€',
      'GBP' => '£',
      'JPY' => '¥',
      _ => '$currencyCode ',
    };

String formatAmount(double amount, {String currencyCode = 'INR'}) =>
    '${currencySymbolFor(currencyCode)}${NumberFormat('#,##0').format(amount)}';
