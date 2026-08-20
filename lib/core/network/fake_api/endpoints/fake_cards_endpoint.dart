import 'dart:async';

import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/network/fake_api/fake_banking_store.dart';

final class FakeCardsEndpoint {
  const FakeCardsEndpoint({
    required FakeBankingStore store,
    required this.latency,
  }) : _store = store;

  final FakeBankingStore _store;
  final Duration latency;

  Future<List<Map<String, Object?>>> getCards() async {
    await Future<void>.delayed(latency);
    return _store.copyList(_store.cards);
  }

  Future<List<Map<String, Object?>>> toggleBlock(
    String cardId,
  ) async {
    await Future<void>.delayed(latency);

    final index = _store.cards.indexWhere(
      (Map<String, Object?> card) => card['id'] == cardId,
    );

    if (index < 0) {
      throw const FakeApiException('Cartão não encontrado.');
    }

    final card = Map<String, Object?>.from(
      _store.cards[index],
    );

    card['isBlocked'] = !(card['isBlocked'] as bool);
    _store.cards[index] = card;

    return _store.copyList(_store.cards);
  }
}
