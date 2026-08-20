abstract final class MoneyInputParser {
  static int cents(String input) {
    final normalized = input
        .replaceAll('R\$', '')
        .replaceAll(' ', '')
        .replaceAll('.', '')
        .replaceAll(',', '.');

    final value = double.tryParse(normalized) ?? 0;
    return (value * 100).round();
  }
}
