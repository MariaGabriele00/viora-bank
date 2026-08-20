import 'package:get_it/get_it.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/transactions/data/datasources/transactions_remote_data_source.dart';
import 'package:viora_bank/features/transactions/data/repositories/transactions_repository_impl.dart';
import 'package:viora_bank/features/transactions/domain/repositories/transactions_repository.dart';
import 'package:viora_bank/features/transactions/domain/usecases/get_transactions.dart';
import 'package:viora_bank/features/transactions/presentation/cubit/transactions_cubit.dart';

void registerTransactionsDependencies(GetIt getIt) {
  getIt.registerLazySingleton<TransactionsRemoteDataSource>(
    () => TransactionsRemoteDataSourceImpl(
      getIt<FakeApiClient>(),
    ),
  );

  getIt.registerLazySingleton<TransactionsRepository>(
    () => TransactionsRepositoryImpl(
      getIt<TransactionsRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => GetTransactions(
      getIt<TransactionsRepository>(),
    ),
  );

  getIt.registerFactory(
    () => TransactionsCubit(
      getIt<GetTransactions>(),
    ),
  );
}
