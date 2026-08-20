import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/auth/data/models/auth_session_model.dart';

abstract interface class AuthRemoteDataSource {
  Future<AuthSessionModel> authenticate({
    required String document,
    required String password,
  });
}

final class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  const AuthRemoteDataSourceImpl(this._client);

  final FakeApiClient _client;

  @override
  Future<AuthSessionModel> authenticate({
    required String document,
    required String password,
  }) async {
    final json = await _client.authenticate(
      document: document,
      password: password,
    );

    return AuthSessionModel.fromJson(json);
  }
}
