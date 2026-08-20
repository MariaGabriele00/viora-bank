import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/data/fake_banking_api.dart';
import 'package:viora_bank/features/home/domain/account_overview.dart';
import 'package:viora_bank/features/home/domain/home_repository.dart';
import 'package:viora_bank/features/home/domain/money.dart';

final class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._api);

  final FakeBankingApi _api;

  @override
  Future<Result<AccountOverview>> getOverview() async {
    try {
      final dto = await _api.getAccount();
      final available = dto.creditLimitCents - dto.creditInvoiceCents;
      return Success<AccountOverview>(
        AccountOverview(
          customerName: dto.customerName,
          accountSuffix: dto.accountSuffix,
          balance: Money(dto.balanceCents),
          creditInvoice: Money(dto.creditInvoiceCents),
          creditLimit: Money(dto.creditLimitCents),
          availableLimit: Money(available),
        ),
      );
    } on FakeApiException catch (error) {
      return Failure<AccountOverview>(error.message);
    }
  }
}
