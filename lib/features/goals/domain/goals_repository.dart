import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/domain/financial_goal.dart';
import 'package:viora_bank/features/home/domain/money.dart';

abstract interface class GoalsRepository {
  Future<Result<List<FinancialGoal>>> getGoals();
  Future<Result<List<FinancialGoal>>> deposit({
    required String goalId,
    required Money amount,
  });
}
