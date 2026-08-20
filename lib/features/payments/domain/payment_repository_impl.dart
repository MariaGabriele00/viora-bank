import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/home/domain/money.dart';
import 'package:viora_bank/features/payments/domain/payment_repository.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';

final class PaymentRepositoryImpl implements PaymentRepository {
  const PaymentRepositoryImpl(this._api);

  final FakeBankingApi _api;

  @override
  Future<Result<BankTransaction>> pay({
    required String barcode,
    required Money amount,
  }) async {
    try {
      final dto = await _api.payBill(
        barcode: barcode,
        amountCents: amount.cents,
      );
      return Success<BankTransaction>(
        BankTransaction(
          id: dto.id,
          title: dto.title,
          subtitle: dto.subtitle,
          amount: Money(dto.amountCents),
          kind: TransactionKind.values.byName(dto.kind),
          direction: TransactionDirection.values.byName(dto.direction),
          date: dto.date,
        ),
      );
    } on FakeApiException catch (error) {
      return Failure<BankTransaction>(error.message);
    }
  }
}
