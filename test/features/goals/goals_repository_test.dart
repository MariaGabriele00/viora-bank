import 'package:flutter_test/flutter_test.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/goals/domain/financial_goal.dart';
import 'package:viora_bank/features/goals/domain/goals_repository_impl.dart';
import 'package:viora_bank/features/home/domain/account_overview.dart';
import 'package:viora_bank/features/home/domain/home_repository_impl.dart';
import 'package:viora_bank/features/home/domain/money.dart';

void main() {
  test('guardar dinheiro reduz saldo e aumenta objetivo', () async {
    final api = FakeBankingApi(latency: Duration.zero);
    final goalsRepository = GoalsRepositoryImpl(api);
    final homeRepository = HomeRepositoryImpl(api);

    final before = await homeRepository.getOverview();
    final result = await goalsRepository.deposit(
      goalId: 'goal-trip',
      amount: const Money(10000),
    );
    final after = await homeRepository.getOverview();

    expect((result as Success<List<FinancialGoal>>).value.first.current, const Money(284000));
    expect(
      (after as Success<AccountOverview>).value.balance.cents,
      (before as Success<AccountOverview>).value.balance.cents - 10000,
    );
  });
}
