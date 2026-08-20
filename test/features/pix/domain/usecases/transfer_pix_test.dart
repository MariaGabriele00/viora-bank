import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/pix/domain/repositories/pix_repository.dart';
import 'package:viora_bank/features/pix/domain/usecases/transfer_pix.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class MockPixRepository extends Mock
    implements PixRepository {}

void main() {
  late MockPixRepository repository;
  late TransferPix useCase;

  setUpAll(() {
    registerFallbackValue(const Money(0));
  });

  setUp(() {
    repository = MockPixRepository();
    useCase = TransferPix(repository);
  });

  test('rejeita transferência com valor zero', () async {
    final result = await useCase(
      recipient: 'Ana Souza',
      pixKey: 'ana@email.com',
      amount: const Money(0),
    );

    expect(result, isA<Failure<BankTransaction>>());

    verifyNever(
      () => repository.transfer(
        recipient: any(named: 'recipient'),
        pixKey: any(named: 'pixKey'),
        amount: any(named: 'amount'),
      ),
    );
  });

  test('delega Pix válido ao repository', () async {
    final transaction = BankTransaction(
      id: '1',
      title: 'Pix enviado',
      subtitle: 'Ana Souza',
      amount: const Money(10000),
      kind: TransactionKind.pix,
      direction: TransactionDirection.outgoing,
      date: DateTime(2026, 8, 19),
    );

    when(
      () => repository.transfer(
        recipient: 'Ana Souza',
        pixKey: 'ana@email.com',
        amount: const Money(10000),
      ),
    ).thenAnswer(
      (_) async => Success<BankTransaction>(
        transaction,
      ),
    );

    final result = await useCase(
      recipient: 'Ana Souza',
      pixKey: 'ana@email.com',
      amount: const Money(10000),
    );

    expect(result, isA<Success<BankTransaction>>());
    expect(
      (result as Success<BankTransaction>).value,
      transaction,
    );
  });
}
