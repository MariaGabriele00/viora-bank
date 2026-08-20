import 'dart:async';

import 'package:viora_bank/core/network/fake_api/fake_banking_store.dart';

final class FakeTransactionsEndpoint {
  const FakeTransactionsEndpoint({
    required FakeBankingStore store,
    required this.latency,
  }) : _store = store;

  final FakeBankingStore _store;
  final Duration latency;

  Future<List<Map<String, Object?>>> getTransactions() async {
    await Future<void>.delayed(latency);
    return _store.copyList(_store.transactions);
  }
}
