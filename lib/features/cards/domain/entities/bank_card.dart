import 'package:equatable/equatable.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';

enum BankCardType {
  physical,
  virtual,
}

final class BankCard extends Equatable {
  const BankCard({
    required this.id,
    required this.label,
    required this.lastFour,
    required this.type,
    required this.isBlocked,
    required this.limit,
    required this.availableLimit,
  });

  final String id;
  final String label;
  final String lastFour;
  final BankCardType type;
  final bool isBlocked;
  final Money limit;
  final Money availableLimit;

  @override
  List<Object> get props => <Object>[
        id,
        label,
        lastFour,
        type,
        isBlocked,
        limit,
        availableLimit,
      ];
}
