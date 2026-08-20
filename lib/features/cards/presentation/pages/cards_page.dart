import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_empty_state.dart';
import 'package:viora_bank/features/cards/presentation/cubit/cards_cubit.dart';
import 'package:viora_bank/features/cards/presentation/cubit/cards_state.dart';
import 'package:viora_bank/features/cards/presentation/widgets/bank_card_view.dart';

final class CardsPage extends StatelessWidget {
  const CardsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cartões'),
      ),
      body: BlocBuilder<CardsCubit, CardsState>(
        builder: (BuildContext context, CardsState state) {
          if (state is CardsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is CardsFailure) {
            return VioraEmptyState(
              icon: Icons.credit_card_off_outlined,
              title: 'Cartões indisponíveis',
              message: state.message,
            );
          }

          final ready = state as CardsReady;

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            itemCount: ready.cards.length,
            separatorBuilder: (_, __) {
              return const SizedBox(height: 18);
            },
            itemBuilder: (_, int index) {
              return BankCardView(
                card: ready.cards[index],
              );
            },
          );
        },
      ),
    );
  }
}
