import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/payments/data/models/payment_model.dart';

abstract interface class PaymentRemoteDataSource {
  Future<PaymentModel> pay({
    required String barcode,
    required int amountCents,
  });
}

final class PaymentRemoteDataSourceImpl
    implements PaymentRemoteDataSource {
  const PaymentRemoteDataSourceImpl(this._client);

  final FakeApiClient _client;

  @override
  Future<PaymentModel> pay({
    required String barcode,
    required int amountCents,
  }) async {
    final json = await _client.payBill(
      barcode: barcode,
      amountCents: amountCents,
    );

    return PaymentModel.fromJson(json);
  }
}
