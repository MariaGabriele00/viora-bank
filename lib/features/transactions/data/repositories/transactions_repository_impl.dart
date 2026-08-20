import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/data/datasources/transactions_remote_data_source.dart';
import 'package:viora_bank/features/transactions/data/models/bank_transaction_model.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';
import 'package:viora_bank/features/transactions/domain/repositories/transactions_repository.dart';

final class TransactionsRepositoryImpl
    implements TransactionsRepository {
  const TransactionsRepositoryImpl(this._dataSource);

  final TransactionsRemoteDataSource _dataSource;

  @override
  Future<Result<List<BankTransaction>>> getTransactions() async {
    try {
      final models = await _dataSource.getTransactions();
      final transactions = models
          .map(
            (BankTransactionModel model) => model.toEntity(),
          )
          .toList(growable: false);

      return Success<List<BankTransaction>>(transactions);
    } on FakeApiException catch (error) {
      return Failure<List<BankTransaction>>(error.message);
    }
  }
}
