import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/home/domain/money.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';
import 'package:viora_bank/features/transactions/domain/transactions_repository.dart';

final class TransactionsRepositoryImpl implements TransactionsRepository {
  const TransactionsRepositoryImpl(this._api);

  final FakeBankingApi _api;

  @override
  Future<Result<List<BankTransaction>>> getTransactions() async {
    try {
      final values = await _api.getTransactions();
      return Success<List<BankTransaction>>(
        values.map(_mapTransaction).toList(growable: false),
      );
    } on FakeApiException catch (error) {
      return Failure<List<BankTransaction>>(error.message);
    }
  }

  BankTransaction _mapTransaction(TransactionDto dto) => BankTransaction(
        id: dto.id,
        title: dto.title,
        subtitle: dto.subtitle,
        amount: Money(dto.amountCents),
        kind: TransactionKind.values.byName(dto.kind),
        direction: TransactionDirection.values.byName(dto.direction),
        date: dto.date,
      );
}
