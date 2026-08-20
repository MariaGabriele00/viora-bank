import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/home/data/models/account_overview_model.dart';

abstract interface class HomeRemoteDataSource {
  Future<AccountOverviewModel> getOverview();
}

final class HomeRemoteDataSourceImpl implements HomeRemoteDataSource {
  const HomeRemoteDataSourceImpl(this._client);

  final FakeApiClient _client;

  @override
  Future<AccountOverviewModel> getOverview() async {
    final json = await _client.getAccount();
    return AccountOverviewModel.fromJson(json);
  }
}
