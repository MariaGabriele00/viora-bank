import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/payments/domain/repositories/payment_repository.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class PayBill {
  const PayBill(this._repository);

  final PaymentRepository _repository;

  Future<Result<BankTransaction>> call({
    required String barcode,
    required Money amount,
  }) {
    final cleanBarcode = barcode.replaceAll(RegExp(r'\D'), '');

    if (cleanBarcode.length < 20) {
      return Future<Result<BankTransaction>>.value(
        const Failure<BankTransaction>(
          'Informe um código de barras válido.',
        ),
      );
    }

    if (amount.isZeroOrNegative) {
      return Future<Result<BankTransaction>>.value(
        const Failure<BankTransaction>(
          'Informe um valor maior que zero.',
        ),
      );
    }

    return _repository.pay(
      barcode: cleanBarcode,
      amount: amount,
    );
  }
}
