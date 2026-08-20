import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/transactions/data/models/bank_transaction_model.dart';

abstract interface class TransactionsRemoteDataSource {
  Future<List<BankTransactionModel>> getTransactions();
}

final class TransactionsRemoteDataSourceImpl
    implements TransactionsRemoteDataSource {
  const TransactionsRemoteDataSourceImpl(this._client);

  final FakeApiClient _client;

  @override
  Future<List<BankTransactionModel>> getTransactions() async {
    final json = await _client.getTransactions();

    return json
        .map(BankTransactionModel.fromJson)
        .toList(growable: false);
  }
}
