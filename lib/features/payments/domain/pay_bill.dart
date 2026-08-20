import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/money.dart';
import 'package:viora_bank/features/payments/domain/payment_repository.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';

final class PayBill {
  const PayBill(this._repository);

  final PaymentRepository _repository;

  Future<Result<BankTransaction>> call({
    required String barcode,
    required Money amount,
  }) {
    if (barcode.replaceAll(RegExp(r'\D'), '').length < 20) {
      return Future<Result<BankTransaction>>.value(
        const Failure<BankTransaction>('Informe um código de barras válido.'),
      );
    }
    if (amount.isZeroOrNegative) {
      return Future<Result<BankTransaction>>.value(
        const Failure<BankTransaction>('Informe um valor maior que zero.'),
      );
    }
    return _repository.pay(barcode: barcode, amount: amount);
  }
}
