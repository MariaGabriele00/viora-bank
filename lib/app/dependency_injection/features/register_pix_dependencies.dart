import 'package:get_it/get_it.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/pix/data/datasources/pix_remote_data_source.dart';
import 'package:viora_bank/features/pix/data/repositories/pix_repository_impl.dart';
import 'package:viora_bank/features/pix/domain/repositories/pix_repository.dart';
import 'package:viora_bank/features/pix/domain/usecases/transfer_pix.dart';
import 'package:viora_bank/features/pix/presentation/cubit/pix_cubit.dart';

void registerPixDependencies(GetIt getIt) {
  getIt.registerLazySingleton<PixRemoteDataSource>(
    () => PixRemoteDataSourceImpl(
      getIt<FakeApiClient>(),
    ),
  );

  getIt.registerLazySingleton<PixRepository>(
    () => PixRepositoryImpl(
      getIt<PixRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => TransferPix(
      getIt<PixRepository>(),
    ),
  );

  getIt.registerFactory(
    () => PixCubit(
      getIt<TransferPix>(),
    ),
  );
}
