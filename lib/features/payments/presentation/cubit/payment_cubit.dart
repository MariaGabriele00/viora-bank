import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/payments/domain/usecases/pay_bill.dart';
import 'package:viora_bank/features/payments/presentation/cubit/payment_state.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class PaymentCubit extends Cubit<PaymentState> {
  PaymentCubit(this._payBill) : super(const PaymentIdle());

  final PayBill _payBill;

  Future<void> pay({
    required String barcode,
    required int amountCents,
  }) async {
    emit(const PaymentLoading());

    final result = await _payBill(
      barcode: barcode,
      amount: Money(amountCents),
    );

    if (result is Success<BankTransaction>) {
      emit(PaymentSuccess(result.value));
      return;
    }

    final failure = result as Failure<BankTransaction>;
    emit(PaymentFailure(failure.message));
  }
}
