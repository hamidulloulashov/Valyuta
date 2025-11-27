class NumberFormatter {
  static String format(double number) {
    final formattedNumber = number.toStringAsFixed(2);
    final parts = formattedNumber.split('.');
    final intPart = parts[0];
    final decimalPart = parts.length > 1 ? parts[1] : '00';

    String formatted = '';
    int count = 0;

    for (int i = intPart.length - 1; i >= 0; i--) {
      if (count == 3) {
        formatted = ',$formatted';
        count = 0;
      }
      formatted = intPart[i] + formatted;
      count++;
    }

    return '$formatted.$decimalPart';
  }
}