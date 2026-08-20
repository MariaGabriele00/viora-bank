import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/auth/domain/auth_repository.dart';
import 'package:viora_bank/features/auth/domain/auth_session.dart';

final class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._api);

  final FakeBankingApi _api;

  @override
  Future<Result<AuthSession>> authenticate({
    required String document,
    required String password,
  }) async {
    try {
      final token = await _api.authenticate(
        document: document,
        password: password,
      );
      return Success<AuthSession>(
        AuthSession(customerName: 'Maria Gabriele', token: token),
      );
    } on FakeApiException catch (error) {
      return Failure<AuthSession>(error.message);
    }
  }
}
