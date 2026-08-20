import 'package:get_it/get_it.dart';
import 'package:viora_bank/core/network/fake_api/fake_api_client.dart';
import 'package:viora_bank/features/payments/data/datasources/payment_remote_data_source.dart';
import 'package:viora_bank/features/payments/data/repositories/payment_repository_impl.dart';
import 'package:viora_bank/features/payments/domain/repositories/payment_repository.dart';
import 'package:viora_bank/features/payments/domain/usecases/pay_bill.dart';
import 'package:viora_bank/features/payments/presentation/cubit/payment_cubit.dart';

void registerPaymentsDependencies(GetIt getIt) {
  getIt.registerLazySingleton<PaymentRemoteDataSource>(
    () => PaymentRemoteDataSourceImpl(
      getIt<FakeApiClient>(),
    ),
  );

  getIt.registerLazySingleton<PaymentRepository>(
    () => PaymentRepositoryImpl(
      getIt<PaymentRemoteDataSource>(),
    ),
  );

  getIt.registerFactory(
    () => PayBill(
      getIt<PaymentRepository>(),
    ),
  );

  getIt.registerFactory(
    () => PaymentCubit(
      getIt<PayBill>(),
    ),
  );
}
