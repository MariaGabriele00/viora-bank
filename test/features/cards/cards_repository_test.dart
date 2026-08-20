import 'package:flutter_test/flutter_test.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/cards/domain/bank_card.dart';
import 'package:viora_bank/features/cards/domain/cards_repository_impl.dart';

void main() {
  test('bloqueia e desbloqueia cartão no estado compartilhado', () async {
    final repository = CardsRepositoryImpl(
      FakeBankingApi(latency: Duration.zero),
    );

    final blocked = await repository.toggleBlock('card-physical');
    final unblocked = await repository.toggleBlock('card-physical');

    expect((blocked as Success<List<BankCard>>).value.first.isBlocked, isTrue);
    expect((unblocked as Success<List<BankCard>>).value.first.isBlocked, isFalse);
  });
}
