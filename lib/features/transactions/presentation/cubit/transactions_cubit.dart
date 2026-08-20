import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/result/result.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';
import 'package:viora_bank/features/transactions/domain/usecases/get_transactions.dart';
import 'package:viora_bank/features/transactions/presentation/cubit/transactions_state.dart';

final class TransactionsCubit extends Cubit<TransactionsState> {
  TransactionsCubit(this._getTransactions)
      : super(const TransactionsLoading());

  final GetTransactions _getTransactions;

  Future<void> load() async {
    emit(const TransactionsLoading());

    final result = await _getTransactions();

    if (result is Success<List<BankTransaction>>) {
      emit(TransactionsReady(result.value));
      return;
    }

    final failure = result as Failure<List<BankTransaction>>;
    emit(TransactionsFailure(failure.message));
  }
}
