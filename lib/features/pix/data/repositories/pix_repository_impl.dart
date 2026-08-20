import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/pix/data/datasources/pix_remote_data_source.dart';
import 'package:viora_bank/features/pix/domain/repositories/pix_repository.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class PixRepositoryImpl implements PixRepository {
  const PixRepositoryImpl(this._dataSource);

  final PixRemoteDataSource _dataSource;

  @override
  Future<Result<BankTransaction>> transfer({
    required String recipient,
    required String pixKey,
    required Money amount,
  }) async {
    try {
      final model = await _dataSource.transfer(
        recipient: recipient,
        pixKey: pixKey,
        amountCents: amount.cents,
      );

      return Success<BankTransaction>(model.toEntity());
    } on FakeApiException catch (error) {
      return Failure<BankTransaction>(error.message);
    }
  }
}
