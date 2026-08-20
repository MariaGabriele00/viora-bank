import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_empty_state.dart';
import 'package:viora_bank/features/goals/presentation/cubit/goals_cubit.dart';
import 'package:viora_bank/features/goals/presentation/cubit/goals_state.dart';
import 'package:viora_bank/features/goals/presentation/widgets/financial_goal_card.dart';

final class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Objetivos'),
      ),
      body: BlocBuilder<GoalsCubit, GoalsState>(
        builder: (BuildContext context, GoalsState state) {
          if (state is GoalsLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (state is GoalsFailure) {
            return VioraEmptyState(
              icon: Icons.flag_outlined,
              title: 'Objetivos indisponíveis',
              message: state.message,
            );
          }

          final ready = state as GoalsReady;

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            itemCount: ready.goals.length,
            separatorBuilder: (_, __) {
              return const SizedBox(height: 14);
            },
            itemBuilder: (_, int index) {
              return FinancialGoalCard(
                goal: ready.goals[index],
              );
            },
          );
        },
      ),
    );
  }
}
