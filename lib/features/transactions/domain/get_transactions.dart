import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';
import 'package:viora_bank/features/transactions/domain/transactions_repository.dart';

final class GetTransactions {
  const GetTransactions(this._repository);

  final TransactionsRepository _repository;

  Future<Result<List<BankTransaction>>> call() =>
      _repository.getTransactions();
}
