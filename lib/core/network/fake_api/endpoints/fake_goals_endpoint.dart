import 'dart:async';

import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/network/fake_api/fake_banking_store.dart';

final class FakeGoalsEndpoint {
  const FakeGoalsEndpoint({
    required FakeBankingStore store,
    required this.latency,
  }) : _store = store;

  final FakeBankingStore _store;
  final Duration latency;

  Future<List<Map<String, Object?>>> getGoals() async {
    await Future<void>.delayed(latency);
    return _store.copyList(_store.goals);
  }

  Future<List<Map<String, Object?>>> deposit({
    required String goalId,
    required int amountCents,
  }) async {
    await Future<void>.delayed(latency);

    if (amountCents > _store.balanceCents) {
      throw const FakeApiException(
        'Saldo insuficiente para guardar esse valor.',
      );
    }

    final index = _store.goals.indexWhere(
      (Map<String, Object?> goal) => goal['id'] == goalId,
    );

    if (index < 0) {
      throw const FakeApiException(
        'Objetivo não encontrado.',
      );
    }

    final goal = Map<String, Object?>.from(
      _store.goals[index],
    );

    _store.balanceCents -= amountCents;
    goal['currentCents'] =
        (goal['currentCents'] as int) + amountCents;
    _store.goals[index] = goal;

    _store.transactions.insert(
      0,
      <String, Object?>{
        'id': _store.nextTransactionId(),
        'title': 'Dinheiro guardado',
        'subtitle': goal['name'] as String,
        'amountCents': amountCents,
        'kind': 'transfer',
        'direction': 'outgoing',
        'date': DateTime.now().toIso8601String(),
      },
    );

    return _store.copyList(_store.goals);
  }
}
