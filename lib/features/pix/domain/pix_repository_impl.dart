import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/home/domain/money.dart';
import 'package:viora_bank/features/pix/domain/pix_repository.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';

final class PixRepositoryImpl implements PixRepository {
  const PixRepositoryImpl(this._api);

  final FakeBankingApi _api;

  @override
  Future<Result<BankTransaction>> transfer({
    required String recipient,
    required String pixKey,
    required Money amount,
  }) async {
    try {
      final dto = await _api.transferPix(
        recipient: recipient,
        pixKey: pixKey,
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
