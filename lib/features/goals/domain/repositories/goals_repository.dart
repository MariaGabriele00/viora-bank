import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';

abstract interface class GoalsRepository {
  Future<Result<List<FinancialGoal>>> getGoals();

  Future<Result<List<FinancialGoal>>> deposit({
    required String goalId,
    required Money amount,
  });
}
