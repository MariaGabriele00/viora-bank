import 'package:viora_bank/core/network/fake_api/fake_api_seed.dart';

final class FakeBankingStore {
  FakeBankingStore()
      : transactions = FakeApiSeed.transactions(),
        cards = FakeApiSeed.cards(),
        goals = FakeApiSeed.goals();

  int balanceCents = 875042;
  int sequence = 100;

  final List<Map<String, Object?>> transactions;
  final List<Map<String, Object?>> cards;
  final List<Map<String, Object?>> goals;

  String nextTransactionId() {
    sequence += 1;
    return 'tx-$sequence';
  }

  List<Map<String, Object?>> copyList(
    List<Map<String, Object?>> source,
  ) {
    return source
        .map(Map<String, Object?>.from)
        .toList(growable: false);
  }
}
