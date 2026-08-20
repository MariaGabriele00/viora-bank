import 'dart:async';

import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/network/fake_api/fake_banking_store.dart';

final class FakePaymentsEndpoint {
  const FakePaymentsEndpoint({
    required FakeBankingStore store,
    required this.latency,
  }) : _store = store;

  final FakeBankingStore _store;
  final Duration latency;

  Future<Map<String, Object?>> payBill({
    required String barcode,
    required int amountCents,
  }) async {
    await Future<void>.delayed(latency);

    if (barcode.replaceAll(RegExp(r'\D'), '').length < 20) {
      throw const FakeApiException(
        'Código de barras inválido.',
      );
    }

    if (amountCents > _store.balanceCents) {
      throw const FakeApiException(
        'Saldo insuficiente para o pagamento.',
      );
    }

    _store.balanceCents -= amountCents;

    final transaction = <String, Object?>{
      'id': _store.nextTransactionId(),
      'title': 'Conta paga',
      'subtitle': 'Boleto bancário',
      'amountCents': amountCents,
      'kind': 'payment',
      'direction': 'outgoing',
      'date': DateTime.now().toIso8601String(),
    };

    _store.transactions.insert(0, transaction);

    return Map<String, Object?>.from(transaction);
  }
}
