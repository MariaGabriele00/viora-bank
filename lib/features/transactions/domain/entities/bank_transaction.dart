import 'package:equatable/equatable.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';

enum TransactionKind {
  pix,
  card,
  payment,
  transfer,
  deposit,
}

enum TransactionDirection {
  incoming,
  outgoing,
}

final class BankTransaction extends Equatable {
  const BankTransaction({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.kind,
    required this.direction,
    required this.date,
  });

  final String id;
  final String title;
  final String subtitle;
  final Money amount;
  final TransactionKind kind;
  final TransactionDirection direction;
  final DateTime date;

  @override
  List<Object> get props => <Object>[
        id,
        title,
        subtitle,
        amount,
        kind,
        direction,
        date,
      ];
}
