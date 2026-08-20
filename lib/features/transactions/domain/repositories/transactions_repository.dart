import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

abstract interface class TransactionsRepository {
  Future<Result<List<BankTransaction>>> getTransactions();
}
