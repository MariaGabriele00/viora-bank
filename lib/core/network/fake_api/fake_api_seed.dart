abstract final class FakeApiSeed {
  static List<Map<String, Object?>> transactions() {
    return <Map<String, Object?>>[
      <String, Object?>{
        'id': 'tx-1',
        'title': 'Pix recebido',
        'subtitle': 'Ana Souza',
        'amountCents': 125000,
        'kind': 'pix',
        'direction': 'incoming',
        'date': DateTime(2026, 8, 19, 9, 42).toIso8601String(),
      },
      <String, Object?>{
        'id': 'tx-2',
        'title': 'Mercado Aurora',
        'subtitle': 'Cartão final 4821',
        'amountCents': 18740,
        'kind': 'card',
        'direction': 'outgoing',
        'date': DateTime(2026, 8, 18, 18, 20).toIso8601String(),
      },
      <String, Object?>{
        'id': 'tx-3',
        'title': 'Stream+',
        'subtitle': 'Assinatura',
        'amountCents': 5590,
        'kind': 'card',
        'direction': 'outgoing',
        'date': DateTime(2026, 8, 18, 8, 15).toIso8601String(),
      },
      <String, Object?>{
        'id': 'tx-4',
        'title': 'Conta de energia',
        'subtitle': 'Pagamento',
        'amountCents': 14370,
        'kind': 'payment',
        'direction': 'outgoing',
        'date': DateTime(2026, 8, 16, 15, 4).toIso8601String(),
      },
      <String, Object?>{
        'id': 'tx-5',
        'title': 'Salário',
        'subtitle': 'Viora Labs',
        'amountCents': 520000,
        'kind': 'deposit',
        'direction': 'incoming',
        'date': DateTime(2026, 8, 5, 7, 30).toIso8601String(),
      },
    ];
  }

  static List<Map<String, Object?>> cards() {
    return <Map<String, Object?>>[
      <String, Object?>{
        'id': 'card-physical',
        'label': 'Viora Pink',
        'lastFour': '4821',
        'type': 'physical',
        'isBlocked': false,
        'limitCents': 600000,
        'availableLimitCents': 415763,
      },
      <String, Object?>{
        'id': 'card-virtual',
        'label': 'Viora Virtual',
        'lastFour': '9014',
        'type': 'virtual',
        'isBlocked': false,
        'limitCents': 600000,
        'availableLimitCents': 415763,
      },
    ];
  }

  static List<Map<String, Object?>> goals() {
    return <Map<String, Object?>>[
      <String, Object?>{
        'id': 'goal-trip',
        'name': 'Viagem',
        'emoji': '✈️',
        'currentCents': 274000,
        'targetCents': 500000,
      },
      <String, Object?>{
        'id': 'goal-notebook',
        'name': 'Notebook novo',
        'emoji': '💻',
        'currentCents': 145000,
        'targetCents': 800000,
      },
    ];
  }
}
