import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/money.dart';
import 'package:viora_bank/features/payments/domain/pay_bill.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';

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

final class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit(this._payBill) : super(const PaymentIdle());

  final PayBill _payBill;

  Future<void> pay({required String barcode, required int amountCents}) async {
    emit(const PaymentLoading());
    final result = await _payBill(
      barcode: barcode,
      amount: Money(amountCents),
    );
    if (result is Success<BankTransaction>) {
      emit(PaymentSuccess(result.value));
      return;
    }
    emit(PaymentFailure((result as Failure<BankTransaction>).message));
  }
}
