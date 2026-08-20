import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';
import 'package:viora_bank/features/transactions/domain/get_transactions.dart';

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

final class TransactionsCubit extends Cubit<TransactionsState> {
  TransactionsCubit(this._getTransactions) : super(const TransactionsLoading());

  final GetTransactions _getTransactions;

  Future<void> load() async {
    emit(const TransactionsLoading());
    final result = await _getTransactions();
    if (result is Success<List<BankTransaction>>) {
      emit(TransactionsReady(result.value));
      return;
    }
    emit(
      TransactionsFailure((result as Failure<List<BankTransaction>>).message),
    );
  }
}
