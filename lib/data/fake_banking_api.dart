import 'dart:async';

final class AccountDto {
  const AccountDto({
    required this.customerName,
    required this.accountSuffix,
    required this.balanceCents,
    required this.creditInvoiceCents,
    required this.creditLimitCents,
  });

  final String customerName;
  final String accountSuffix;
  final int balanceCents;
  final int creditInvoiceCents;
  final int creditLimitCents;
}

final class TransactionDto {
  const TransactionDto({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amountCents,
    required this.kind,
    required this.direction,
    required this.date,
  });

  final String id;
  final String title;
  final String subtitle;
  final int amountCents;
  final String kind;
  final String direction;
  final DateTime date;
}

final class CardDto {
  const CardDto({
    required this.id,
    required this.label,
    required this.lastFour,
    required this.type,
    required this.isBlocked,
    required this.limitCents,
    required this.availableLimitCents,
  });

  final String id;
  final String label;
  final String lastFour;
  final String type;
  final bool isBlocked;
  final int limitCents;
  final int availableLimitCents;

  CardDto copyWith({bool? isBlocked}) => CardDto(
        id: id,
        label: label,
        lastFour: lastFour,
        type: type,
        isBlocked: isBlocked ?? this.isBlocked,
        limitCents: limitCents,
        availableLimitCents: availableLimitCents,
      );
}

final class GoalDto {
  const GoalDto({
    required this.id,
    required this.name,
    required this.emoji,
    required this.currentCents,
    required this.targetCents,
  });

  final String id;
  final String name;
  final String emoji;
  final int currentCents;
  final int targetCents;

  GoalDto copyWith({int? currentCents}) => GoalDto(
        id: id,
        name: name,
        emoji: emoji,
        currentCents: currentCents ?? this.currentCents,
        targetCents: targetCents,
      );
}

final class FakeApiException implements Exception {
  const FakeApiException(this.message);

  final String message;
}

final class FakeBankingApi {
  FakeBankingApi({this.latency = const Duration(milliseconds: 450)});

  final Duration latency;
  int _balanceCents = 875042;
  int _sequence = 100;

  final List<TransactionDto> _transactions = <TransactionDto>[
    TransactionDto(
      id: 'tx-1',
      title: 'Pix recebido',
      subtitle: 'Ana Souza',
      amountCents: 125000,
      kind: 'pix',
      direction: 'incoming',
      date: DateTime(2026, 8, 19, 9, 42),
    ),
    TransactionDto(
      id: 'tx-2',
      title: 'Mercado Aurora',
      subtitle: 'Cartão final 4821',
      amountCents: 18740,
      kind: 'card',
      direction: 'outgoing',
      date: DateTime(2026, 8, 18, 18, 20),
    ),
    TransactionDto(
      id: 'tx-3',
      title: 'Stream+',
      subtitle: 'Assinatura',
      amountCents: 5590,
      kind: 'card',
      direction: 'outgoing',
      date: DateTime(2026, 8, 18, 8, 15),
    ),
    TransactionDto(
      id: 'tx-4',
      title: 'Conta de energia',
      subtitle: 'Pagamento',
      amountCents: 14370,
      kind: 'payment',
      direction: 'outgoing',
      date: DateTime(2026, 8, 16, 15, 4),
    ),
    TransactionDto(
      id: 'tx-5',
      title: 'Salário',
      subtitle: 'Viora Labs',
      amountCents: 520000,
      kind: 'deposit',
      direction: 'incoming',
      date: DateTime(2026, 8, 5, 7, 30),
    ),
  ];

  final List<CardDto> _cards = <CardDto>[
    const CardDto(
      id: 'card-physical',
      label: 'Viora Pink',
      lastFour: '4821',
      type: 'physical',
      isBlocked: false,
      limitCents: 600000,
      availableLimitCents: 415763,
    ),
    const CardDto(
      id: 'card-virtual',
      label: 'Viora Virtual',
      lastFour: '9014',
      type: 'virtual',
      isBlocked: false,
      limitCents: 600000,
      availableLimitCents: 415763,
    ),
  ];

  final List<GoalDto> _goals = <GoalDto>[
    const GoalDto(
      id: 'goal-trip',
      name: 'Viagem',
      emoji: '✈️',
      currentCents: 274000,
      targetCents: 500000,
    ),
    const GoalDto(
      id: 'goal-notebook',
      name: 'Notebook novo',
      emoji: '💻',
      currentCents: 145000,
      targetCents: 800000,
    ),
  ];

  Future<void> _delay() => Future<void>.delayed(latency);

  Future<String> authenticate({
    required String document,
    required String password,
  }) async {
    await _delay();
    if (document != '12345678900' || password != '1234') {
      throw const FakeApiException(
          'CPF ou senha inválidos. Use os dados de demonstração.');
    }
    return 'viora-demo-token';
  }

  Future<AccountDto> getAccount() async {
    await _delay();
    return AccountDto(
      customerName: 'Maria Gabriele',
      accountSuffix: '0027',
      balanceCents: _balanceCents,
      creditInvoiceCents: 184237,
      creditLimitCents: 600000,
    );
  }

  Future<List<TransactionDto>> getTransactions() async {
    await _delay();
    return List<TransactionDto>.unmodifiable(_transactions);
  }

  Future<TransactionDto> transferPix({
    required String recipient,
    required String pixKey,
    required int amountCents,
  }) async {
    await _delay();
    if (amountCents > _balanceCents) {
      throw const FakeApiException('Saldo insuficiente para concluir o Pix.');
    }
    if (amountCents > 500000) {
      throw const FakeApiException(
          'Valor acima do limite Pix de demonstração.');
    }
    _balanceCents -= amountCents;
    _sequence += 1;
    final transaction = TransactionDto(
      id: 'tx-$_sequence',
      title: 'Pix enviado',
      subtitle: recipient,
      amountCents: amountCents,
      kind: 'pix',
      direction: 'outgoing',
      date: DateTime.now(),
    );
    _transactions.insert(0, transaction);
    return transaction;
  }

  Future<List<CardDto>> getCards() async {
    await _delay();
    return List<CardDto>.unmodifiable(_cards);
  }

  Future<List<CardDto>> toggleCardBlock(String cardId) async {
    await _delay();
    final index = _cards.indexWhere((CardDto card) => card.id == cardId);
    if (index < 0) {
      throw const FakeApiException('Cartão não encontrado.');
    }
    final card = _cards[index];
    _cards[index] = card.copyWith(isBlocked: !card.isBlocked);
    return List<CardDto>.unmodifiable(_cards);
  }

  Future<List<GoalDto>> getGoals() async {
    await _delay();
    return List<GoalDto>.unmodifiable(_goals);
  }

  Future<List<GoalDto>> depositGoal({
    required String goalId,
    required int amountCents,
  }) async {
    await _delay();
    if (amountCents > _balanceCents) {
      throw const FakeApiException(
          'Saldo insuficiente para guardar esse valor.');
    }
    final index = _goals.indexWhere((GoalDto goal) => goal.id == goalId);
    if (index < 0) {
      throw const FakeApiException('Objetivo não encontrado.');
    }
    final goal = _goals[index];
    _balanceCents -= amountCents;
    _goals[index] =
        goal.copyWith(currentCents: goal.currentCents + amountCents);
    _sequence += 1;
    _transactions.insert(
      0,
      TransactionDto(
        id: 'tx-$_sequence',
        title: 'Dinheiro guardado',
        subtitle: goal.name,
        amountCents: amountCents,
        kind: 'transfer',
        direction: 'outgoing',
        date: DateTime.now(),
      ),
    );
    return List<GoalDto>.unmodifiable(_goals);
  }

  Future<TransactionDto> payBill({
    required String barcode,
    required int amountCents,
  }) async {
    await _delay();
    if (barcode.replaceAll(RegExp(r'\D'), '').length < 20) {
      throw const FakeApiException('Código de barras inválido.');
    }
    if (amountCents > _balanceCents) {
      throw const FakeApiException('Saldo insuficiente para o pagamento.');
    }
    _balanceCents -= amountCents;
    _sequence += 1;
    final transaction = TransactionDto(
      id: 'tx-$_sequence',
      title: 'Conta paga',
      subtitle: 'Boleto bancário',
      amountCents: amountCents,
      kind: 'payment',
      direction: 'outgoing',
      date: DateTime.now(),
    );
    _transactions.insert(0, transaction);
    return transaction;
  }
}
