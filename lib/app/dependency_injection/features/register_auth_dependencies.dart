import 'package:get_it/get_it.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:viora_bank/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:viora_bank/features/auth/domain/repositories/auth_repository.dart';
import 'package:viora_bank/features/auth/domain/usecases/authenticate.dart';
import 'package:viora_bank/features/auth/presentation/cubit/login_cubit.dart';

void registerAuthDependencies(GetIt getIt) {
  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      getIt<FakeApiClient>(),
    ),
  );

  getIt.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(
      getIt<AuthRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => Authenticate(
      getIt<AuthRepository>(),
    ),
  );

  getIt.registerFactory(
    () => LoginCubit(
      getIt<Authenticate>(),
    ),
  );
}
