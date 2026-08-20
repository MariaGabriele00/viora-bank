import 'package:equatable/equatable.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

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
