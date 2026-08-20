import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';
import 'package:viora_bank/features/goals/domain/repositories/goals_repository.dart';

final class GetGoals {
  const GetGoals(this._repository);

  final GoalsRepository _repository;

  Future<Result<List<FinancialGoal>>> call() {
    return _repository.getGoals();
  }
}
