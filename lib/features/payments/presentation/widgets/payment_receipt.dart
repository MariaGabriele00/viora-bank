import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets/viora_button.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/features/transactions/domain/entities/bank_transaction.dart';

final class PaymentReceipt extends StatelessWidget {
  const PaymentReceipt({
    required this.transaction,
    required this.onDone,
    super.key,
  });

  final BankTransaction transaction;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const CircleAvatar(
            radius: 38,
            backgroundColor: AppColors.primarySoft,
            child: Icon(
              Icons.check_rounded,
              size: 42,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Pagamento concluído',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w900,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            CurrencyFormatter.format(
              transaction.amount.cents,
            ),
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 30),
          VioraButton(
            label: 'Concluir',
            onPressed: onDone,
          ),
        ],
      ),
    );
  }
}
