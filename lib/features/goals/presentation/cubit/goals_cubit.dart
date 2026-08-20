import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';
import 'package:viora_bank/features/goals/domain/usecases/deposit_goal.dart';
import 'package:viora_bank/features/goals/domain/usecases/get_goals.dart';
import 'package:viora_bank/features/goals/presentation/cubit/goals_state.dart';

final class GoalsCubit extends Cubit<GoalsState> {
  GoalsCubit(
    this._getGoals,
    this._depositGoal,
  ) : super(const GoalsLoading());

  final GetGoals _getGoals;
  final DepositGoal _depositGoal;

  Future<void> load() async {
    emit(const GoalsLoading());
    await _resolve(_getGoals());
  }

  Future<void> deposit({
    required String goalId,
    required int amountCents,
  }) async {
    await _resolve(
      _depositGoal(
        goalId: goalId,
        amount: Money(amountCents),
      ),
    );
  }

  Future<void> _resolve(
    Future<Result<List<FinancialGoal>>> request,
  ) async {
    final result = await request;

    if (result is Success<List<FinancialGoal>>) {
      emit(GoalsReady(result.value));
      return;
    }

    final failure = result as Failure<List<FinancialGoal>>;
    emit(GoalsFailure(failure.message));
  }
}
