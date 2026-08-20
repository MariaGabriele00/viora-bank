import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/features/cards/domain/bank_card.dart';
import 'package:viora_bank/features/cards/presentation/cards_cubit.dart';

final class CardsPage extends StatelessWidget {
  const CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cartões')),
      body: BlocBuilder<CardsCubit, CardsState>(
        builder: (BuildContext context, CardsState state) {
          if (state is CardsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is CardsFailure) {
            return VioraEmptyState(icon: Icons.credit_card_off_outlined, title: 'Cartões indisponíveis', message: state.message);
          }
          final ready = state as CardsReady;
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            itemCount: ready.cards.length,
            separatorBuilder: (_, __) => const SizedBox(height: 18),
            itemBuilder: (_, int index) => _CardView(card: ready.cards[index]),
          );
        },
      ),
    );
  }
}

final class _CardView extends StatelessWidget {
  const _CardView({required this.card});

  final BankCard card;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          height: 190,
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: card.isBlocked
                  ? const <Color>[Color(0xFF81777B), Color(0xFF4E484A)]
                  : const <Color>[AppColors.primary, AppColors.primaryDark],
            ),
            borderRadius: BorderRadius.circular(26),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(children: <Widget>[const Text('VioraBank', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 18)), const Spacer(), Icon(card.type == BankCardType.virtual ? Icons.phone_android_rounded : Icons.contactless_rounded, color: Colors.white)]),
              const Spacer(),
              Text('•••• •••• •••• ${card.lastFour}', style: const TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 1.4)),
              const SizedBox(height: 12),
              Text(card.label, style: const TextStyle(color: Colors.white70)),
            ],
          ),
        ),
        const SizedBox(height: 12),
        VioraCard(
          child: Column(
            children: <Widget>[
              Row(children: <Widget>[const Text('Limite disponível'), const Spacer(), Text(CurrencyFormatter.format(card.availableLimit.cents), style: const TextStyle(fontWeight: FontWeight.w900))]),
              const SizedBox(height: 12),
              Row(children: <Widget>[Expanded(child: OutlinedButton.icon(onPressed: () => context.read<CardsCubit>().toggleBlock(card.id), icon: Icon(card.isBlocked ? Icons.lock_open_rounded : Icons.lock_rounded), label: Text(card.isBlocked ? 'Desbloquear' : 'Bloquear'))), const SizedBox(width: 10), Expanded(child: OutlinedButton.icon(onPressed: () => _showDetails(context), icon: const Icon(Icons.visibility_outlined), label: const Text('Detalhes')))]),
            ],
          ),
        ),
      ],
    );
  }

  void _showDetails(BuildContext context) {
    showModalBottomSheet<void>(context: context, showDragHandle: true, builder: (_) => Padding(padding: const EdgeInsets.fromLTRB(24, 0, 24, 30), child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[const Text('Dados fictícios do cartão', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w900)), const SizedBox(height: 18), Text('Número: 4532 9012 7811 ${card.lastFour}'), const Text('Validade: 12/31'), const Text('CVV: 742'), const SizedBox(height: 10), const Text('Dados gerados apenas para demonstração.', style: TextStyle(color: AppColors.muted))])));
  }
}
