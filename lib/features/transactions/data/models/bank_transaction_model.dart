import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class BankTransactionModel {
  const BankTransactionModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.amountCents,
    required this.kind,
    required this.direction,
    required this.date,
  });

  factory BankTransactionModel.fromJson(
    Map<String, Object?> json,
  ) {
    return BankTransactionModel(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      amountCents: json['amountCents'] as int,
      kind: json['kind'] as String,
      direction: json['direction'] as String,
      date: DateTime.parse(json['date'] as String),
    );
  }

  final String id;
  final String title;
  final String subtitle;
  final int amountCents;
  final String kind;
  final String direction;
  final DateTime date;

  BankTransaction toEntity() {
    return BankTransaction(
      id: id,
      title: title,
      subtitle: subtitle,
      amount: Money(amountCents),
      kind: TransactionKind.values.byName(kind),
      direction: TransactionDirection.values.byName(direction),
      date: date,
    );
  }
}
