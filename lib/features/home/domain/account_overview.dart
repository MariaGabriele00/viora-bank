import 'package:equatable/equatable.dart';
import 'package:viora_bank/features/home/domain/money.dart';

final class AccountOverview extends Equatable {
  const AccountOverview({
    required this.customerName,
    required this.accountSuffix,
    required this.balance,
    required this.creditInvoice,
    required this.creditLimit,
    required this.availableLimit,
  });

  final String customerName;
  final String accountSuffix;
  final Money balance;
  final Money creditInvoice;
  final Money creditLimit;
  final Money availableLimit;

  @override
  List<Object> get props => <Object>[
        customerName,
        accountSuffix,
        balance,
        creditInvoice,
        creditLimit,
        availableLimit,
      ];
}
