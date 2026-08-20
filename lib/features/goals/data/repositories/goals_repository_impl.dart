import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/data/datasources/goals_remote_data_source.dart';
import 'package:viora_bank/features/goals/data/models/financial_goal_model.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';
import 'package:viora_bank/features/goals/domain/repositories/goals_repository.dart';

final class GoalsRepositoryImpl implements GoalsRepository {
  const GoalsRepositoryImpl(this._dataSource);

  final GoalsRemoteDataSource _dataSource;

  @override
  Future<Result<List<FinancialGoal>>> getGoals() {
    return _load(_dataSource.getGoals);
  }

  @override
  Future<Result<List<FinancialGoal>>> deposit({
    required String goalId,
    required Money amount,
  }) {
    return _load(
      () => _dataSource.deposit(
        goalId: goalId,
        amountCents: amount.cents,
      ),
    );
  }

  Future<Result<List<FinancialGoal>>> _load(
    Future<List<FinancialGoalModel>> Function() request,
  ) async {
    try {
      final models = await request();
      final goals = models
          .map(
            (FinancialGoalModel model) => model.toEntity(),
          )
          .toList(growable: false);

      return Success<List<FinancialGoal>>(goals);
    } on FakeApiException catch (error) {
      return Failure<List<FinancialGoal>>(error.message);
    }
  }
}
