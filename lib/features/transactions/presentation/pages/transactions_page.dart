import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_empty_state.dart';
import 'package:viora_bank/features/transactions/presentation/cubit/transactions_cubit.dart';
import 'package:viora_bank/features/transactions/presentation/cubit/transactions_state.dart';
import 'package:viora_bank/features/transactions/presentation/widgets/transaction_tile.dart';

final class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Extrato'),
      ),
      body: BlocBuilder<TransactionsCubit, TransactionsState>(
        builder: (
          BuildContext context,
          TransactionsState state,
        ) {
          if (state is TransactionsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is TransactionsFailure) {
            return VioraEmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'Extrato indisponível',
              message: state.message,
            );
          }

          final transactions =
              (state as TransactionsReady).transactions;

          if (transactions.isEmpty) {
            return const VioraEmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'Nenhuma movimentação',
              message: 'Suas movimentações aparecerão aqui.',
            );
          }

          return RefreshIndicator(
            onRefresh:
                context.read<TransactionsCubit>().load,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              itemCount: transactions.length,
              separatorBuilder: (_, __) {
                return const Divider(height: 1);
              },
              itemBuilder: (_, int index) {
                return TransactionTile(
                  transaction: transactions[index],
                );
              },
            ),
          );
        },
      ),
    );
  }
}
