import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';

final class BankCardModel {
  const BankCardModel({
    required this.id,
    required this.label,
    required this.lastFour,
    required this.type,
    required this.isBlocked,
    required this.limitCents,
    required this.availableLimitCents,
  });

  factory BankCardModel.fromJson(Map<String, Object?> json) {
    return BankCardModel(
      id: json['id'] as String,
      label: json['label'] as String,
      lastFour: json['lastFour'] as String,
      type: json['type'] as String,
      isBlocked: json['isBlocked'] as bool,
      limitCents: json['limitCents'] as int,
      availableLimitCents: json['availableLimitCents'] as int,
    );
  }

  final String id;
  final String label;
  final String lastFour;
  final String type;
  final bool isBlocked;
  final int limitCents;
  final int availableLimitCents;

  BankCard toEntity() {
    return BankCard(
      id: id,
      label: label,
      lastFour: lastFour,
      type: BankCardType.values.byName(type),
      isBlocked: isBlocked,
      limit: Money(limitCents),
      availableLimit: Money(availableLimitCents),
    );
  }
}
