import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/domain/financial_goal.dart';
import 'package:viora_bank/features/goals/domain/goals_usecases.dart';
import 'package:viora_bank/features/home/domain/money.dart';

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

final class GoalsCubit extends Cubit<GoalsState> {
  GoalsCubit(this._getGoals, this._depositGoal) : super(const GoalsLoading());

  final GetGoals _getGoals;
  final DepositGoal _depositGoal;

  Future<void> load() async {
    emit(const GoalsLoading());
    await _resolve(_getGoals());
  }

  Future<void> deposit({required String goalId, required int amountCents}) async {
    await _resolve(_depositGoal(goalId: goalId, amount: Money(amountCents)));
  }

  Future<void> _resolve(
    Future<Result<List<FinancialGoal>>> request,
  ) async {
    final result = await request;
    if (result is Success<List<FinancialGoal>>) {
      emit(GoalsReady(result.value));
      return;
    }
    emit(GoalsFailure((result as Failure<List<FinancialGoal>>).message));
  }
}
