/// Utilities for formatting currencies, numbers, and dates in accounting views.
class CurrencyFormatter {
  CurrencyFormatter._();

  static const String defaultSymbol = '\$';

  /// Format an amount into standard localized ledger currency (e.g. $1,250.00)
  static String format(
    double amount, {
    String symbol = defaultSymbol,
    bool showSign = false,
    int decimals = 2,
  }) {
    final absAmount = amount.abs();
    final parts = absAmount.toStringAsFixed(decimals).split('.');
    final integerPart = parts[0];
    final decimalPart = parts.length > 1 ? '.${parts[1]}' : '';

    // Insert thousands commas
    final buffer = StringBuffer();
    final len = integerPart.length;
    for (int i = 0; i < len; i++) {
      if (i > 0 && (len - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(integerPart[i]);
    }

    final formattedNumber = '$symbol${buffer.toString()}$decimalPart';

    if (showSign) {
      if (amount > 0) return '+ $formattedNumber';
      if (amount < 0) return '- $formattedNumber';
      return formattedNumber;
    }

    if (amount < 0) return '-$formattedNumber';
    return formattedNumber;
  }

  /// Compact representation for charts and KPI cards (e.g. $45.2K, $1.4M)
  static String formatCompact(double amount, {String symbol = defaultSymbol}) {
    final abs = amount.abs();
    final sign = amount < 0 ? '-' : '';
    if (abs >= 1000000) {
      return '$sign$symbol${(abs / 1000000).toStringAsFixed(1)}M';
    } else if (abs >= 1000) {
      return '$sign$symbol${(abs / 1000).toStringAsFixed(1)}K';
    }
    return '$sign$symbol${abs.toStringAsFixed(0)}';
  }

  /// Format date for ledger headers and lists (e.g., "Today", "Yesterday", "Oct 24")
  static String formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final target = DateTime(date.year, date.month, date.day);

    if (target == today) return 'Today';
    if (target == today.subtract(const Duration(days: 1))) return 'Yesterday';

    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
