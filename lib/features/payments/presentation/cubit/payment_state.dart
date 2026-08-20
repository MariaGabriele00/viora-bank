import 'package:equatable/equatable.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

sealed class PaymentState extends Equatable {
  const PaymentState();

  @override
  List<Object?> get props => <Object?>[];
}

final class PaymentIdle extends PaymentState {
  const PaymentIdle();
}

final class PaymentLoading extends PaymentState {
  const PaymentLoading();
}

final class PaymentSuccess extends PaymentState {
  const PaymentSuccess(this.transaction);

  final BankTransaction transaction;

  @override
  List<Object?> get props => <Object?>[transaction];
}

final class PaymentFailure extends PaymentState {
  const PaymentFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
