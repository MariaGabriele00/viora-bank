import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/core/formatters/date_formatter.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class TransactionTile extends StatelessWidget {
  const TransactionTile({
    required this.transaction,
    super.key,
  });

  final BankTransaction transaction;

  @override
  Widget build(BuildContext context) {
    final incoming =
        transaction.direction == TransactionDirection.incoming;
    final sign = incoming ? '+' : '-';
    final color = incoming
        ? AppColors.success
        : AppColors.text;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        children: <Widget>[
          CircleAvatar(
            backgroundColor: AppColors.primarySoft,
            child: Icon(
              _icon(transaction.kind),
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  transaction.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  '${transaction.subtitle} • ${AppDateFormatter.short(transaction.date)}',
                  style: const TextStyle(
                    color: AppColors.muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '$sign ${CurrencyFormatter.format(transaction.amount.cents)}',
            style: TextStyle(
              fontWeight: FontWeight.w800,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  IconData _icon(TransactionKind kind) {
    return switch (kind) {
      TransactionKind.pix => Icons.pix_rounded,
      TransactionKind.card => Icons.credit_card_rounded,
      TransactionKind.payment => Icons.barcode_reader,
      TransactionKind.transfer => Icons.savings_outlined,
      TransactionKind.deposit => Icons.arrow_downward_rounded,
    };
  }
}
