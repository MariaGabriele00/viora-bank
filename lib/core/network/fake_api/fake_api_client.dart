import 'package:viora_bank/core/network/fake_api/endpoints/fake_account_endpoint.dart';
import 'package:viora_bank/core/network/fake_api/endpoints/fake_auth_endpoint.dart';
import 'package:viora_bank/core/network/fake_api/endpoints/fake_cards_endpoint.dart';
import 'package:viora_bank/core/network/fake_api/endpoints/fake_goals_endpoint.dart';
import 'package:viora_bank/core/network/fake_api/endpoints/fake_payments_endpoint.dart';
import 'package:viora_bank/core/network/fake_api/endpoints/fake_pix_endpoint.dart';
import 'package:viora_bank/core/network/fake_api/endpoints/fake_transactions_endpoint.dart';
import 'package:viora_bank/core/network/fake_api/fake_banking_store.dart';

final class FakeApiClient {
  FakeApiClient({
    Duration latency = const Duration(milliseconds: 450),
  }) {
    final store = FakeBankingStore();

    _auth = FakeAuthEndpoint(
      latency: latency,
    );
    _account = FakeAccountEndpoint(
      store: store,
      latency: latency,
    );
    _transactions = FakeTransactionsEndpoint(
      store: store,
      latency: latency,
    );
    _pix = FakePixEndpoint(
      store: store,
      latency: latency,
    );
    _cards = FakeCardsEndpoint(
      store: store,
      latency: latency,
    );
    _goals = FakeGoalsEndpoint(
      store: store,
      latency: latency,
    );
    _payments = FakePaymentsEndpoint(
      store: store,
      latency: latency,
    );
  }

  late final FakeAuthEndpoint _auth;
  late final FakeAccountEndpoint _account;
  late final FakeTransactionsEndpoint _transactions;
  late final FakePixEndpoint _pix;
  late final FakeCardsEndpoint _cards;
  late final FakeGoalsEndpoint _goals;
  late final FakePaymentsEndpoint _payments;

  Future<Map<String, Object?>> authenticate({
    required String document,
    required String password,
  }) {
    return _auth.authenticate(
      document: document,
      password: password,
    );
  }

  Future<Map<String, Object?>> getAccount() {
    return _account.getAccount();
  }

  Future<List<Map<String, Object?>>> getTransactions() {
    return _transactions.getTransactions();
  }

  Future<Map<String, Object?>> transferPix({
    required String recipient,
    required String pixKey,
    required int amountCents,
  }) {
    return _pix.transfer(
      recipient: recipient,
      pixKey: pixKey,
      amountCents: amountCents,
    );
  }

  Future<List<Map<String, Object?>>> getCards() {
    return _cards.getCards();
  }

  Future<List<Map<String, Object?>>> toggleCardBlock(
    String cardId,
  ) {
    return _cards.toggleBlock(cardId);
  }

  Future<List<Map<String, Object?>>> getGoals() {
    return _goals.getGoals();
  }

  Future<List<Map<String, Object?>>> depositGoal({
    required String goalId,
    required int amountCents,
  }) {
    return _goals.deposit(
      goalId: goalId,
      amountCents: amountCents,
    );
  }

  Future<Map<String, Object?>> payBill({
    required String barcode,
    required int amountCents,
  }) {
    return _payments.payBill(
      barcode: barcode,
      amountCents: amountCents,
    );
  }
}
