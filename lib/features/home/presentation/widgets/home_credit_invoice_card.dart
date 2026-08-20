import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets/viora_card.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';

final class HomeCreditInvoiceCard extends StatelessWidget {
  const HomeCreditInvoiceCard({
    required this.overview,
    required this.onTap,
    super.key,
  });

  final AccountOverview overview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final used = overview.creditInvoice.cents /
        overview.creditLimit.cents;

    return VioraCard(
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            const Row(
              children: <Widget>[
                Icon(
                  Icons.credit_card_rounded,
                  color: AppColors.primary,
                ),
                SizedBox(width: 8),
                Text(
                  'Cartão de crédito',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                Spacer(),
                Icon(Icons.chevron_right_rounded),
              ],
            ),
            const SizedBox(height: 22),
            const Text(
              'Fatura atual',
              style: TextStyle(color: AppColors.muted),
            ),
            const SizedBox(height: 4),
            Text(
              CurrencyFormatter.format(
                overview.creditInvoice.cents,
              ),
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(99),
              child: LinearProgressIndicator(
                minHeight: 8,
                value: used,
                backgroundColor: AppColors.primarySoft,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              '${CurrencyFormatter.format(overview.availableLimit.cents)} de limite disponível',
              style: const TextStyle(
                color: AppColors.muted,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
