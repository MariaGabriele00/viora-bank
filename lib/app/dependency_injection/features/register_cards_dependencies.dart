import 'package:get_it/get_it.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/cards/data/datasources/cards_remote_data_source.dart';
import 'package:viora_bank/features/cards/data/repositories/cards_repository_impl.dart';
import 'package:viora_bank/features/cards/domain/repositories/cards_repository.dart';
import 'package:viora_bank/features/cards/domain/usecases/get_cards.dart';
import 'package:viora_bank/features/cards/domain/usecases/toggle_card_block.dart';
import 'package:viora_bank/features/cards/presentation/cubit/cards_cubit.dart';

void registerCardsDependencies(GetIt getIt) {
  getIt.registerLazySingleton<CardsRemoteDataSource>(
    () => CardsRemoteDataSourceImpl(
      getIt<FakeApiClient>(),
    ),
  );

  getIt.registerLazySingleton<CardsRepository>(
    () => CardsRepositoryImpl(
      getIt<CardsRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => GetCards(
      getIt<CardsRepository>(),
    ),
  );

  getIt.registerFactory(
    () => ToggleCardBlock(
      getIt<CardsRepository>(),
    ),
  );

  getIt.registerFactory(
    () => CardsCubit(
      getIt<GetCards>(),
      getIt<ToggleCardBlock>(),
    ),
  );
}
