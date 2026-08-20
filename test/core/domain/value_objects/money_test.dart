import 'package:flutter_test/flutter_test.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';

void main() {
  group('Money', () {
    test('soma valores em centavos sem perda de precisão', () {
      const first = Money(1099);
      const second = Money(201);

      final result = first + second;

      expect(result, const Money(1300));
    });

    test('identifica valor zero ou negativo', () {
      expect(const Money(0).isZeroOrNegative, isTrue);
      expect(const Money(-1).isZeroOrNegative, isTrue);
      expect(const Money(1).isZeroOrNegative, isFalse);
    });
  });
}
