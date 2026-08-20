import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:viora_bank/features/auth/domain/entities/auth_session.dart';
import 'package:viora_bank/features/auth/domain/repositories/auth_repository.dart';

final class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl(this._dataSource);

  final AuthRemoteDataSource _dataSource;

  @override
  Future<Result<AuthSession>> authenticate({
    required String document,
    required String password,
  }) async {
    try {
      final model = await _dataSource.authenticate(
        document: document,
        password: password,
      );

      return Success<AuthSession>(model.toEntity());
    } on FakeApiException catch (error) {
      return Failure<AuthSession>(error.message);
    }
  }
}
