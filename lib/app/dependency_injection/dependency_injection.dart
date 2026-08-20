import 'package:get_it/get_it.dart';
import 'package:viora_bank/app/dependency_injection/features/register_auth_dependencies.dart';
import 'package:viora_bank/app/dependency_injection/features/register_cards_dependencies.dart';
import 'package:viora_bank/app/dependency_injection/features/register_goals_dependencies.dart';
import 'package:viora_bank/app/dependency_injection/features/register_home_dependencies.dart';
import 'package:viora_bank/app/dependency_injection/features/register_payments_dependencies.dart';
import 'package:viora_bank/app/dependency_injection/features/register_pix_dependencies.dart';
import 'package:viora_bank/app/dependency_injection/features/register_transactions_dependencies.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies({
  FakeApiClient? apiClient,
}) {
  getIt.registerSingleton<FakeApiClient>(
    apiClient ?? FakeApiClient(),
  );

  registerAuthDependencies(getIt);
  registerHomeDependencies(getIt);
  registerTransactionsDependencies(getIt);
  registerPixDependencies(getIt);
  registerCardsDependencies(getIt);
  registerGoalsDependencies(getIt);
  registerPaymentsDependencies(getIt);
}
