import 'package:flutter_test/flutter_test.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/cards/data/datasources/cards_remote_data_source.dart';
import 'package:viora_bank/features/cards/data/repositories/cards_repository_impl.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';

void main() {
  test('bloqueia e desbloqueia cartão no estado compartilhado', () async {
    final client = FakeApiClient(
      latency: Duration.zero,
    );

    final repository = CardsRepositoryImpl(
      CardsRemoteDataSourceImpl(client),
    );

    final blocked = await repository.toggleBlock(
      'card-physical',
    );

    final unblocked = await repository.toggleBlock(
      'card-physical',
    );

    expect(
      (blocked as Success<List<BankCard>>)
          .value
          .first
          .isBlocked,
      isTrue,
    );

    expect(
      (unblocked as Success<List<BankCard>>)
          .value
          .first
          .isBlocked,
      isFalse,
    );
  });
}
