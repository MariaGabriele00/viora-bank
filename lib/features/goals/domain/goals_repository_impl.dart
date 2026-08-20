import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/goals/domain/financial_goal.dart';
import 'package:viora_bank/features/goals/domain/goals_repository.dart';
import 'package:viora_bank/features/home/domain/money.dart';

final class GoalsRepositoryImpl implements GoalsRepository {
  const GoalsRepositoryImpl(this._api);

  final FakeBankingApi _api;

  @override
  Future<Result<List<FinancialGoal>>> getGoals() => _load(_api.getGoals);

  @override
  Future<Result<List<FinancialGoal>>> deposit({
    required String goalId,
    required Money amount,
  }) =>
      _load(
        () => _api.depositGoal(goalId: goalId, amountCents: amount.cents),
      );

  Future<Result<List<FinancialGoal>>> _load(
    Future<List<GoalDto>> Function() request,
  ) async {
    try {
      final values = await request();
      return Success<List<FinancialGoal>>(
        values.map(_mapGoal).toList(growable: false),
      );
    } on FakeApiException catch (error) {
      return Failure<List<FinancialGoal>>(error.message);
    }
  }

  FinancialGoal _mapGoal(GoalDto dto) => FinancialGoal(
        id: dto.id,
        name: dto.name,
        emoji: dto.emoji,
        current: Money(dto.currentCents),
        target: Money(dto.targetCents),
      );
}
