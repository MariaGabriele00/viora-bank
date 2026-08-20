import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';

final class BankCardSurface extends StatelessWidget {
  const BankCardSurface({
    required this.card,
    super.key,
  });

  final BankCard card;

  @override
  Widget build(BuildContext context) {
    final colors = card.isBlocked
        ? const <Color>[
            Color(0xFF81777B),
            Color(0xFF4E484A),
          ]
        : const <Color>[
            AppColors.primary,
            AppColors.primaryDark,
          ];

    return Container(
      height: 190,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: colors),
        borderRadius: BorderRadius.circular(26),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              const Text(
                'VioraBank',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
              const Spacer(),
              Icon(
                card.type == BankCardType.virtual
                    ? Icons.phone_android_rounded
                    : Icons.contactless_rounded,
                color: Colors.white,
              ),
            ],
          ),
          const Spacer(),
          Text(
            '•••• •••• •••• ${card.lastFour}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            card.label,
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
