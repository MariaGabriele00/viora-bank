import 'package:get_it/get_it.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/home/data/datasources/home_remote_data_source.dart';
import 'package:viora_bank/features/home/data/repositories/home_repository_impl.dart';
import 'package:viora_bank/features/home/domain/repositories/home_repository.dart';
import 'package:viora_bank/features/home/domain/usecases/get_account_overview.dart';
import 'package:viora_bank/features/home/presentation/cubit/home_cubit.dart';

void registerHomeDependencies(GetIt getIt) {
  getIt.registerLazySingleton<HomeRemoteDataSource>(
    () => HomeRemoteDataSourceImpl(
      getIt<FakeApiClient>(),
    ),
  );

  getIt.registerLazySingleton<HomeRepository>(
    () => HomeRepositoryImpl(
      getIt<HomeRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => GetAccountOverview(
      getIt<HomeRepository>(),
    ),
  );

  getIt.registerFactory(
    () => HomeCubit(
      getIt<GetAccountOverview>(),
    ),
  );
}
