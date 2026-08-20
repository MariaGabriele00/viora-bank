import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/payments/data/datasources/payment_remote_data_source.dart';
import 'package:viora_bank/features/payments/domain/repositories/payment_repository.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class PaymentRepositoryImpl implements PaymentRepository {
  const PaymentRepositoryImpl(this._dataSource);

  final PaymentRemoteDataSource _dataSource;

  @override
  Future<Result<BankTransaction>> pay({
    required String barcode,
    required Money amount,
  }) async {
    try {
      final model = await _dataSource.pay(
        barcode: barcode,
        amountCents: amount.cents,
      );

      return Success<BankTransaction>(model.toEntity());
    } on FakeApiException catch (error) {
      return Failure<BankTransaction>(error.message);
    }
  }
}
