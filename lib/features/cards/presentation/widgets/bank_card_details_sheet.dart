import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';

final class BankCardDetailsSheet extends StatelessWidget {
  const BankCardDetailsSheet({
    required this.card,
    super.key,
  });

  final BankCard card;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 30),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text(
            'Dados fictícios do cartão',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Número: 4532 9012 7811 ${card.lastFour}',
          ),
          const Text('Validade: 12/31'),
          const Text('CVV: 742'),
          const SizedBox(height: 10),
          const Text(
            'Dados gerados apenas para demonstração.',
            style: TextStyle(color: AppColors.muted),
          ),
        ],
      ),
    );
  }
}
