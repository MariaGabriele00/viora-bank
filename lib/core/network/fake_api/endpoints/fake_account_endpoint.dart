import 'dart:async';

import 'package:viora_bank/core/network/fake_api/fake_banking_store.dart';

final class FakeAccountEndpoint {
  const FakeAccountEndpoint({
    required FakeBankingStore store,
    required this.latency,
  }) : _store = store;

  final FakeBankingStore _store;
  final Duration latency;

  Future<Map<String, Object?>> getAccount() async {
    await Future<void>.delayed(latency);

    return <String, Object?>{
      'customerName': 'Maria Gabriele',
      'accountSuffix': '0027',
      'balanceCents': _store.balanceCents,
      'creditInvoiceCents': 184237,
      'creditLimitCents': 600000,
    };
  }
}
