import 'dart:async';

import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/network/fake_api/fake_banking_store.dart';

final class FakePixEndpoint {
  const FakePixEndpoint({
    required FakeBankingStore store,
    required this.latency,
  }) : _store = store;

  final FakeBankingStore _store;
  final Duration latency;

  Future<Map<String, Object?>> transfer({
    required String recipient,
    required String pixKey,
    required int amountCents,
  }) async {
    await Future<void>.delayed(latency);

    if (amountCents > _store.balanceCents) {
      throw const FakeApiException(
        'Saldo insuficiente para concluir o Pix.',
      );
    }

    if (amountCents > 500000) {
      throw const FakeApiException(
        'Valor acima do limite Pix de demonstração.',
      );
    }

    _store.balanceCents -= amountCents;

    final transaction = <String, Object?>{
      'id': _store.nextTransactionId(),
      'title': 'Pix enviado',
      'subtitle': recipient,
      'amountCents': amountCents,
      'kind': 'pix',
      'direction': 'outgoing',
      'date': DateTime.now().toIso8601String(),
      'pixKey': pixKey,
    };

    _store.transactions.insert(0, transaction);

    return Map<String, Object?>.from(transaction);
  }
}
