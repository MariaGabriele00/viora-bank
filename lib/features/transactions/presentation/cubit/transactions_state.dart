import 'package:equatable/equatable.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

sealed class TransactionsState extends Equatable {
  const TransactionsState();

  @override
  List<Object?> get props => <Object?>[];
}

final class TransactionsLoading extends TransactionsState {
  const TransactionsLoading();
}

final class TransactionsReady extends TransactionsState {
  const TransactionsReady(this.transactions);

  final List<BankTransaction> transactions;

  @override
  List<Object?> get props => <Object?>[transactions];
}

final class TransactionsFailure extends TransactionsState {
  const TransactionsFailure(this.message);

  final String message;

  @override
  List<Object?> get props => <Object?>[message];
}
