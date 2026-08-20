import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/domain/financial_goal.dart';
import 'package:viora_bank/features/goals/domain/goals_repository.dart';
import 'package:viora_bank/features/home/domain/money.dart';

final class GetGoals {
  const GetGoals(this._repository);

  final GoalsRepository _repository;

  Future<Result<List<FinancialGoal>>> call() => _repository.getGoals();
}

final class DepositGoal {
  const DepositGoal(this._repository);

  final GoalsRepository _repository;

  Future<Result<List<FinancialGoal>>> call({
    required String goalId,
    required Money amount,
  }) {
    if (amount.isZeroOrNegative) {
      return Future<Result<List<FinancialGoal>>>.value(
        const Failure<List<FinancialGoal>>(
          'O valor precisa ser maior que zero.',
        ),
      );
    }
    return _repository.deposit(goalId: goalId, amount: amount);
  }
}
