// utils/financial_formatter.dart
import 'package:intl/intl.dart';

class NumberFormatter {
  // Main formatting function
  static String formatFinancial(
      num amount, {
        bool isCurrency = true,
        bool compact = false,
        String symbol = 'Ksh.',
        int decimals = 2,
        String? locale,
      }) {
    locale ??= 'en_US';

    if (isCurrency) {
      if (compact) {
        // For large amounts, show compact format (1.5K, 2.3M)
        if (amount >= 1000000) {
          return '${symbol}${(amount / 1000000).toStringAsFixed(1)}M';
        } else if (amount >= 10000) {
          return '${symbol}${(amount / 1000).toStringAsFixed(1)}K';
        }
      }

      // Regular currency formatting
      final format = NumberFormat.currency(
        locale: locale,
        symbol: symbol,
        decimalDigits: decimals,
      );
      return format.format(amount);
    }

    // Non-currency number formatting
    final format = NumberFormat('#,##0.${'0' * decimals}', locale);
    return format.format(amount);
  }
}