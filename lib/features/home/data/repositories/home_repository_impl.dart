import 'package:viora_bank/core/network/fake_api/fake_api_exception.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/data/datasources/home_remote_data_source.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';
import 'package:viora_bank/features/home/domain/repositories/home_repository.dart';

final class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._dataSource);

  final HomeRemoteDataSource _dataSource;

  @override
  Future<Result<AccountOverview>> getOverview() async {
    try {
      final model = await _dataSource.getOverview();
      return Success<AccountOverview>(model.toEntity());
    } on FakeApiException catch (error) {
      return Failure<AccountOverview>(error.message);
    }
  }
}
