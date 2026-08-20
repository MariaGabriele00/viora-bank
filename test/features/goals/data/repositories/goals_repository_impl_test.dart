import 'package:flutter_test/flutter_test.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/goals/data/datasources/goals_remote_data_source.dart';
import 'package:viora_bank/features/goals/data/repositories/goals_repository_impl.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';
import 'package:viora_bank/features/home/data/datasources/home_remote_data_source.dart';
import 'package:viora_bank/features/home/data/repositories/home_repository_impl.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';

void main() {
  test('guardar dinheiro reduz saldo e aumenta objetivo', () async {
    final client = FakeApiClient(
      latency: Duration.zero,
    );

    final goalsRepository = GoalsRepositoryImpl(
      GoalsRemoteDataSourceImpl(client),
    );

    final homeRepository = HomeRepositoryImpl(
      HomeRemoteDataSourceImpl(client),
    );

    final before = await homeRepository.getOverview();

    final result = await goalsRepository.deposit(
      goalId: 'goal-trip',
      amount: const Money(10000),
    );

    final after = await homeRepository.getOverview();

    expect(
      (result as Success<List<FinancialGoal>>)
          .value
          .first
          .current,
      const Money(284000),
    );

    expect(
      (after as Success<AccountOverview>)
          .value
          .balance
          .cents,
      (before as Success<AccountOverview>)
              .value
              .balance
              .cents -
          10000,
    );
  });
}
