import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/goals/data/models/financial_goal_model.dart';

abstract interface class GoalsRemoteDataSource {
  Future<List<FinancialGoalModel>> getGoals();

  Future<List<FinancialGoalModel>> deposit({
    required String goalId,
    required int amountCents,
  });
}

final class GoalsRemoteDataSourceImpl
    implements GoalsRemoteDataSource {
  const GoalsRemoteDataSourceImpl(this._client);

  final FakeApiClient _client;

  @override
  Future<List<FinancialGoalModel>> getGoals() async {
    final json = await _client.getGoals();
    return _mapGoals(json);
  }

  @override
  Future<List<FinancialGoalModel>> deposit({
    required String goalId,
    required int amountCents,
  }) async {
    final json = await _client.depositGoal(
      goalId: goalId,
      amountCents: amountCents,
    );

    return _mapGoals(json);
  }

  List<FinancialGoalModel> _mapGoals(
    List<Map<String, Object?>> json,
  ) {
    return json
        .map(FinancialGoalModel.fromJson)
        .toList(growable: false);
  }
}
