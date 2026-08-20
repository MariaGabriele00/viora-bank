import 'package:get_it/get_it.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/goals/data/datasources/goals_remote_data_source.dart';
import 'package:viora_bank/features/goals/data/repositories/goals_repository_impl.dart';
import 'package:viora_bank/features/goals/domain/repositories/goals_repository.dart';
import 'package:viora_bank/features/goals/domain/usecases/deposit_goal.dart';
import 'package:viora_bank/features/goals/domain/usecases/get_goals.dart';
import 'package:viora_bank/features/goals/presentation/cubit/goals_cubit.dart';

void registerGoalsDependencies(GetIt getIt) {
  getIt.registerLazySingleton<GoalsRemoteDataSource>(
    () => GoalsRemoteDataSourceImpl(
      getIt<FakeApiClient>(),
    ),
  );

  getIt.registerLazySingleton<GoalsRepository>(
    () => GoalsRepositoryImpl(
      getIt<GoalsRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => GetGoals(
      getIt<GoalsRepository>(),
    ),
  );

  getIt.registerFactory(
    () => DepositGoal(
      getIt<GoalsRepository>(),
    ),
  );

  getIt.registerFactory(
    () => GoalsCubit(
      getIt<GetGoals>(),
      getIt<DepositGoal>(),
    ),
  );
}
