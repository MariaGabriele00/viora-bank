import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/domain/value_objects/money.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/pix/domain/usecases/transfer_pix.dart';
import 'package:viora_bank/features/pix/presentation/cubit/pix_state.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class PixCubit extends Cubit<PixState> {
  PixCubit(this._transferPix) : super(const PixIdle());

  final TransferPix _transferPix;

  Future<void> transfer({
    required String recipient,
    required String pixKey,
    required int amountCents,
  }) async {
    emit(const PixLoading());

    final result = await _transferPix(
      recipient: recipient,
      pixKey: pixKey,
      amount: Money(amountCents),
    );

    if (result is Success<BankTransaction>) {
      emit(PixSuccess(result.value));
      return;
    }

    final failure = result as Failure<BankTransaction>;
    emit(PixFailure(failure.message));
  }

  void reset() {
    emit(const PixIdle());
  }
}
