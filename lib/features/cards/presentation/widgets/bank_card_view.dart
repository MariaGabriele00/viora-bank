import 'package:flutter/material.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';
import 'package:viora_bank/features/cards/presentation/widgets/bank_card_actions.dart';
import 'package:viora_bank/features/cards/presentation/widgets/bank_card_surface.dart';

final class BankCardView extends StatelessWidget {
  const BankCardView({
    required this.card,
    super.key,
  });

  final BankCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        BankCardSurface(card: card),
        const SizedBox(height: 12),
        BankCardActions(card: card),
      ],
    );
  }
}
