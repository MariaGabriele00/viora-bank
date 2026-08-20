import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';

abstract interface class HomeRepository {
  Future<Result<AccountOverview>> getOverview();
}
