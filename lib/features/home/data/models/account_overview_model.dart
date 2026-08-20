import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';

final class AccountOverviewModel {
  const AccountOverviewModel({
    required this.customerName,
    required this.accountSuffix,
    required this.balanceCents,
    required this.creditInvoiceCents,
    required this.creditLimitCents,
  });

  factory AccountOverviewModel.fromJson(
    Map<String, Object?> json,
  ) {
    return AccountOverviewModel(
      customerName: json['customerName'] as String,
      accountSuffix: json['accountSuffix'] as String,
      balanceCents: json['balanceCents'] as int,
      creditInvoiceCents: json['creditInvoiceCents'] as int,
      creditLimitCents: json['creditLimitCents'] as int,
    );
  }

  final String customerName;
  final String accountSuffix;
  final int balanceCents;
  final int creditInvoiceCents;
  final int creditLimitCents;

  AccountOverview toEntity() {
    final availableLimit = creditLimitCents - creditInvoiceCents;

    return AccountOverview(
      customerName: customerName,
      accountSuffix: accountSuffix,
      balance: Money(balanceCents),
      creditInvoice: Money(creditInvoiceCents),
      creditLimit: Money(creditLimitCents),
      availableLimit: Money(availableLimit),
    );
  }
}
