import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';

final class FinancialGoalModel {
  const FinancialGoalModel({
    required this.id,
    required this.name,
    required this.emoji,
    required this.currentCents,
    required this.targetCents,
  });

  factory FinancialGoalModel.fromJson(
    Map<String, Object?> json,
  ) {
    return FinancialGoalModel(
      id: json['id'] as String,
      name: json['name'] as String,
      emoji: json['emoji'] as String,
      currentCents: json['currentCents'] as int,
      targetCents: json['targetCents'] as int,
    );
  }

  final String id;
  final String name;
  final String emoji;
  final int currentCents;
  final int targetCents;

  FinancialGoal toEntity() {
    return FinancialGoal(
      id: id,
      name: name,
      emoji: emoji,
      current: Money(currentCents),
      target: Money(targetCents),
    );
  }
}
