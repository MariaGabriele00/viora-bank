import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/core/formatters/date_formatter.dart';
import 'package:viora_bank/features/transactions/domain/bank_transaction.dart';
import 'package:viora_bank/features/transactions/presentation/transactions_cubit.dart';

final class TransactionsPage extends StatelessWidget {
  const TransactionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Extrato')),
      body: BlocBuilder<TransactionsCubit, TransactionsState>(
        builder: (BuildContext context, TransactionsState state) {
          if (state is TransactionsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is TransactionsFailure) {
            return VioraEmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'Extrato indisponível',
              message: state.message,
            );
          }
          final transactions = (state as TransactionsReady).transactions;
          if (transactions.isEmpty) {
            return const VioraEmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'Nenhuma movimentação',
              message: 'Suas movimentações aparecerão aqui.',
            );
          }
          return RefreshIndicator(
            onRefresh: context.read<TransactionsCubit>().load,
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              itemCount: transactions.length,
              separatorBuilder: (_, __) => const Divider(height: 1),
              itemBuilder: (_, int index) => _TransactionTile(
                transaction: transactions[index],
              ),
            ),
          );
        },
      ),
    );
  }
}

final class _TransactionTile extends StatelessWidget {
  const _TransactionTile({required this.transaction});

  final BankTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final incoming = transaction.direction == TransactionDirection.incoming;
    final sign = incoming ? '+' : '-';
    final color = incoming ? AppColors.success : AppColors.text;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: <Widget>[
          CircleAvatar(
            backgroundColor: AppColors.primarySoft,
            child: Icon(_icon(transaction.kind), color: AppColors.primary),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(transaction.title, style: const TextStyle(fontWeight: FontWeight.w800)),
                const SizedBox(height: 3),
                Text(
                  '${transaction.subtitle} • ${AppDateFormatter.short(transaction.date)}',
                  style: const TextStyle(color: AppColors.muted, fontSize: 12),
                ),
              ],
            ),
          ),
          Text(
            '$sign ${CurrencyFormatter.format(transaction.amount.cents)}',
            style: TextStyle(fontWeight: FontWeight.w800, color: color),
          ),
        ],
      ),
    );
  }

  IconData _icon(TransactionKind kind) => switch (kind) {
        TransactionKind.pix => Icons.pix_rounded,
        TransactionKind.card => Icons.credit_card_rounded,
        TransactionKind.payment => Icons.barcode_reader,
        TransactionKind.transfer => Icons.savings_outlined,
        TransactionKind.deposit => Icons.arrow_downward_rounded,
      };
}
