import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/auth/domain/entities/auth_session.dart';
import 'package:viora_bank/features/auth/domain/repositories/auth_repository.dart';

final class Authenticate {
  const Authenticate(this._repository);

  final AuthRepository _repository;

  Future<Result<AuthSession>> call({
    required String document,
    required String password,
  }) {
    final cleanDocument = document.replaceAll(RegExp(r'\D'), '');

    if (cleanDocument.length != 11) {
      return Future<Result<AuthSession>>.value(
        const Failure<AuthSession>(
          'Informe um CPF fictício com 11 dígitos.',
        ),
      );
    }

    if (password.length < 4) {
      return Future<Result<AuthSession>>.value(
        const Failure<AuthSession>(
          'A senha precisa ter pelo menos 4 dígitos.',
        ),
      );
    }

    return _repository.authenticate(
      document: cleanDocument,
      password: password,
    );
  }
}
