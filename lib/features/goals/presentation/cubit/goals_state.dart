import 'package:equatable/equatable.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';

sealed class GoalsState extends Equatable {
  const GoalsState();

  @override
  List<Object?> get props => <Object?>[];
}

final class GoalsLoading extends GoalsState {
  const GoalsLoading();
}

final class GoalsReady extends GoalsState {
  const GoalsReady(this.goals);

  final List<FinancialGoal> goals;

  @override
  List<Object?> get props => <Object?>[goals];
}

final class GoalsFailure extends GoalsState {
  const GoalsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
