import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/pix/data/models/pix_transfer_model.dart';

abstract interface class PixRemoteDataSource {
  Future<PixTransferModel> transfer({
    required String recipient,
    required String pixKey,
    required int amountCents,
  });
}

final class PixRemoteDataSourceImpl implements PixRemoteDataSource {
  const PixRemoteDataSourceImpl(this._client);

  final FakeApiClient _client;

  @override
  Future<PixTransferModel> transfer({
    required String recipient,
    required String pixKey,
    required int amountCents,
  }) async {
    final json = await _client.transferPix(
      recipient: recipient,
      pixKey: pixKey,
      amountCents: amountCents,
    );

    return PixTransferModel.fromJson(json);
  }
}
