import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';
import 'package:viora_bank/features/home/domain/repositories/home_repository.dart';
import 'package:viora_bank/features/home/domain/usecases/get_account_overview.dart';
import 'package:viora_bank/features/home/presentation/cubit/home_cubit.dart';
import 'package:viora_bank/features/home/presentation/cubit/home_state.dart';

final class MockHomeRepository extends Mock
    implements HomeRepository {}

void main() {
  test('carrega overview e permite ocultar saldo', () async {
    final repository = MockHomeRepository();

    const overview = AccountOverview(
      customerName: 'Maria',
      accountSuffix: '0027',
      balance: Money(100000),
      creditInvoice: Money(10000),
      creditLimit: Money(500000),
      availableLimit: Money(490000),
    );

    when(repository.getOverview).thenAnswer(
      (_) async => const Success<AccountOverview>(overview),
    );

    final cubit = HomeCubit(
      GetAccountOverview(repository),
    );

    await cubit.load();
    cubit.toggleBalance();

    expect(
      cubit.state,
      const HomeReady(
        overview: overview,
        balanceVisible: false,
      ),
    );

    await cubit.close();
  });
}
