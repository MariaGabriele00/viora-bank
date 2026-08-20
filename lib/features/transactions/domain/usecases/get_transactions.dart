import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';
import 'package:viora_bank/features/transactions/domain/repositories/transactions_repository.dart';

final class GetTransactions {
  const GetTransactions(this._repository);

  final TransactionsRepository _repository;

  Future<Result<List<BankTransaction>>> call() {
    return _repository.getTransactions();
  }
}
