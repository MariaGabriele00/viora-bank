import 'package:equatable/equatable.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';

final class FinancialGoal extends Equatable {
  const FinancialGoal({
    required this.id,
    required this.name,
    required this.emoji,
    required this.current,
    required this.target,
  });

  final String id;
  final String name;
  final String emoji;
  final Money current;
  final Money target;

  double get progress {
    if (target.cents <= 0) {
      return 0;
    }

    final value = current.cents / target.cents;

    if (value > 1) {
      return 1;
    }

    return value;
  }

  @override
  List<Object> get props => <Object>[
        id,
        name,
        emoji,
        current,
        target,
      ];
}
