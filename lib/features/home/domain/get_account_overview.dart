import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/account_overview.dart';
import 'package:viora_bank/features/home/domain/home_repository.dart';

final class GetAccountOverview {
  const GetAccountOverview(this._repository);

  final HomeRepository _repository;

  Future<Result<AccountOverview>> call() => _repository.getOverview();
}
