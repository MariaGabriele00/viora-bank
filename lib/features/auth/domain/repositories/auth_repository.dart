import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/auth/domain/entities/auth_session.dart';

abstract interface class AuthRepository {
  Future<Result<AuthSession>> authenticate({
    required String document,
    required String password,
  });
}
