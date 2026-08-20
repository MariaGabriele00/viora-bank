import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/home/domain/money.dart';
import 'package:viora_bank/features/pix/domain/transfer_pix.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';

sealed class PixState extends Equatable {
  const PixState();

  @override
  List<Object?> get props => <Object?>[];
}

final class PixIdle extends PixState {
  const PixIdle();
}

final class PixLoading extends PixState {
  const PixLoading();
}

final class PixSuccess extends PixState {
  const PixSuccess(this.transaction);

  final BankTransaction transaction;

  @override
  List<Object?> get props => <Object?>[transaction];
}

final class PixFailure extends PixState {
  const PixFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}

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
    emit(PixFailure((result as Failure<BankTransaction>).message));
  }
}
