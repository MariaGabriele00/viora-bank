import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/features/home/domain/entities/account_overview.dart';

final class HomeBalanceCard extends StatelessWidget {
  const HomeBalanceCard({
    required this.overview,
    required this.visible,
    required this.onToggle,
    super.key,
  });

  final AccountOverview overview;
  final bool visible;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    final balanceText = visible
        ? CurrencyFormatter.format(overview.balance.cents)
        : 'R\$ ••••••';

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            AppColors.primary,
            AppColors.primaryDark,
          ],
        ),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Expanded(
                child: Text(
                  'Saldo disponível',
                  style: TextStyle(color: Colors.white70),
                ),
              ),
              IconButton(
                onPressed: onToggle,
                color: Colors.white,
                icon: Icon(
                  visible
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            balanceText,
            key: const Key('balanceText'),
            style: const TextStyle(
              color: Colors.white,
              fontSize: 34,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Conta •••• ${overview.accountSuffix}',
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
