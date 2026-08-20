import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/auth/domain/entities/auth_session.dart';
import 'package:viora_bank/features/auth/domain/repositories/auth_repository.dart';
import 'package:viora_bank/features/auth/domain/usecases/authenticate.dart';

final class MockAuthRepository extends Mock
    implements AuthRepository {}

void main() {
  late MockAuthRepository repository;
  late Authenticate useCase;

  setUp(() {
    repository = MockAuthRepository();
    useCase = Authenticate(repository);
  });

  test('não chama repository quando CPF é inválido', () async {
    final result = await useCase(
      document: '123',
      password: '1234',
    );

    expect(result, isA<Failure<AuthSession>>());

    verifyNever(
      () => repository.authenticate(
        document: any(named: 'document'),
        password: any(named: 'password'),
      ),
    );
  });

  test('autentica quando os dados são válidos', () async {
    const session = AuthSession(
      customerName: 'Maria',
      token: 'token',
    );

    when(
      () => repository.authenticate(
        document: '12345678900',
        password: '1234',
      ),
    ).thenAnswer(
      (_) async => const Success<AuthSession>(session),
    );

    final result = await useCase(
      document: '12345678900',
      password: '1234',
    );

    expect(result, isA<Success<AuthSession>>());
    expect(
      (result as Success<AuthSession>).value,
      session,
    );
  });
}
