import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_card.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/features/cards/domain/entities/bank_card.dart';
import 'package:viora_bank/features/cards/presentation/cubit/cards_cubit.dart';
import 'package:viora_bank/features/cards/presentation/widgets/bank_card_details_sheet.dart';

final class BankCardActions extends StatelessWidget {
  const BankCardActions({
    required this.card,
    super.key,
  });

  final BankCard card;

  @override
  Widget build(BuildContext context) {
    final blockLabel = card.isBlocked
        ? 'Desbloquear'
        : 'Bloquear';

    final blockIcon = card.isBlocked
        ? Icons.lock_open_rounded
        : Icons.lock_rounded;

    return VioraCard(
      child: Column(
        children: <Widget>[
          Row(
            children: <Widget>[
              const Text('Limite disponível'),
              const Spacer(),
              Text(
                CurrencyFormatter.format(
                  card.availableLimit.cents,
                ),
                style: const TextStyle(
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: <Widget>[
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    context.read<CardsCubit>().toggleBlock(
                          card.id,
                        );
                  },
                  icon: Icon(blockIcon),
                  label: Text(blockLabel),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    showModalBottomSheet<void>(
                      context: context,
                      showDragHandle: true,
                      builder: (_) {
                        return BankCardDetailsSheet(
                          card: card,
                        );
                      },
                    );
                  },
                  icon: const Icon(Icons.visibility_outlined),
                  label: const Text('Detalhes'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
