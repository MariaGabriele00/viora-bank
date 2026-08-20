import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';
import 'package:viora_bank/features/home/domain/repositories/home_repository.dart';

final class GetAccountOverview {
  const GetAccountOverview(this._repository);

  final HomeRepository _repository;

  Future<Result<AccountOverview>> call() {
    return _repository.getOverview();
  }
}
