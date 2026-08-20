import 'package:get_it/get_it.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/cards/domain/cards_repository.dart';
import 'package:viora_bank/features/cards/domain/cards_repository_impl.dart';
import 'package:viora_bank/features/cards/domain/get_cards.dart';
import 'package:viora_bank/features/cards/presentation/cards_cubit.dart';
import 'package:viora_bank/features/goals/domain/goals_repository.dart';
import 'package:viora_bank/features/goals/domain/goals_repository_impl.dart';
import 'package:viora_bank/features/goals/domain/goals_usecases.dart';
import 'package:viora_bank/features/goals/presentation/goals_cubit.dart';
import 'package:viora_bank/features/home/domain/get_account_overview.dart';
import 'package:viora_bank/features/home/domain/home_repository.dart';
import 'package:viora_bank/features/home/domain/home_repository_impl.dart';
import 'package:viora_bank/features/home/presentation/home_cubit.dart';
import 'package:viora_bank/features/payments/domain/pay_bill.dart';
import 'package:viora_bank/features/payments/domain/payment_repository.dart';
import 'package:viora_bank/features/payments/domain/payment_repository_impl.dart';
import 'package:viora_bank/features/payments/presentation/payment_cubit.dart';
import 'package:viora_bank/features/pix/domain/pix_repository.dart';
import 'package:viora_bank/features/pix/domain/pix_repository_impl.dart';
import 'package:viora_bank/features/pix/domain/transfer_pix.dart';
import 'package:viora_bank/features/pix/presentation/pix_cubit.dart';
import 'package:viora_bank/features/transactions/domain/get_transactions.dart';
import 'package:viora_bank/features/transactions/domain/transactions_repository.dart';
import 'package:viora_bank/features/transactions/domain/transactions_repository_impl.dart';
import 'package:viora_bank/features/transactions/presentation/transactions_cubit.dart';

final GetIt getIt = GetIt.instance;

void configureDependencies({FakeBankingApi? api}) {
  getIt.registerSingleton<FakeBankingApi>(api ?? FakeBankingApi());

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(getIt<FakeBankingApi>()),
  );
  getIt.registerLazySingleton<TransactionsRepository>(
    () => TransactionsRepositoryImpl(getIt<FakeBankingApi>()),
  );
  getIt.registerLazySingleton<PixRepository>(
    () => PixRepositoryImpl(getIt<FakeBankingApi>()),
  );
  getIt.registerLazySingleton<CardsRepository>(
    () => CardsRepositoryImpl(getIt<FakeBankingApi>()),
  );
  getIt.registerLazySingleton<GoalsRepository>(
    () => GoalsRepositoryImpl(getIt<FakeBankingApi>()),
  );
  getIt.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(getIt<FakeBankingApi>()),
  );

  getIt.registerFactory(() => GetAccountOverview(getIt<HomeRepository>()));
  getIt.registerFactory(() => GetTransactions(getIt<TransactionsRepository>()));
  getIt.registerFactory(() => TransferPix(getIt<PixRepository>()));
  getIt.registerFactory(() => GetCards(getIt<CardsRepository>()));
  getIt.registerFactory(() => ToggleCardBlock(getIt<CardsRepository>()));
  getIt.registerFactory(() => GetGoals(getIt<GoalsRepository>()));
  getIt.registerFactory(() => DepositGoal(getIt<GoalsRepository>()));
  getIt.registerFactory(() => PayBill(getIt<PaymentRepository>()));

  getIt.registerFactory(() => HomeCubit(getIt<GetAccountOverview>()));
  getIt.registerFactory(() => TransactionsCubit(getIt<GetTransactions>()));
  getIt.registerFactory(() => PixCubit(getIt<TransferPix>()));
  getIt.registerFactory(
    () => CardsCubit(getIt<GetCards>(), getIt<ToggleCardBlock>()),
  );
  getIt.registerFactory(
    () => GoalsCubit(getIt<GetGoals>(), getIt<DepositGoal>()),
  );
  getIt.registerFactory(() => PaymentCubit(getIt<PayBill>()));
}
