import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/core/formatters/money_input_parser.dart';
import 'package:viora_bank/features/goals/domain/financial_goal.dart';
import 'package:viora_bank/features/goals/presentation/goals_cubit.dart';

final class GoalsPage extends StatelessWidget {
  const GoalsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Objetivos')),
      body: BlocBuilder<GoalsCubit, GoalsState>(
        builder: (BuildContext context, GoalsState state) {
          if (state is GoalsLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is GoalsFailure) {
            return VioraEmptyState(icon: Icons.flag_outlined, title: 'Objetivos indisponíveis', message: state.message);
          }
          final ready = state as GoalsReady;
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            itemCount: ready.goals.length,
            separatorBuilder: (_, __) => const SizedBox(height: 14),
            itemBuilder: (_, int index) => _GoalCard(goal: ready.goals[index]),
          );
        },
      ),
    );
  }
}

final class _GoalCard extends StatelessWidget {
  const _GoalCard({required this.goal});

  final FinancialGoal goal;

  @override
  Widget build(BuildContext context) {
    return VioraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(children: <Widget>[Text(goal.emoji, style: const TextStyle(fontSize: 28)), const SizedBox(width: 10), Expanded(child: Text(goal.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)))]),
          const SizedBox(height: 18),
          Text('${CurrencyFormatter.format(goal.current.cents)} de ${CurrencyFormatter.format(goal.target.cents)}', style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ClipRRect(borderRadius: BorderRadius.circular(99), child: LinearProgressIndicator(value: goal.progress, minHeight: 9, backgroundColor: AppColors.primarySoft)),
          const SizedBox(height: 16),
          OutlinedButton.icon(onPressed: () => _deposit(context), icon: const Icon(Icons.add_rounded), label: const Text('Guardar dinheiro')),
        ],
      ),
    );
  }

  Future<void> _deposit(BuildContext context) async {
    final controller = TextEditingController();
    final value = await showModalBottomSheet<int>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (BuildContext sheetContext) => Padding(
        padding: EdgeInsets.fromLTRB(20, 0, 20, MediaQuery.viewInsetsOf(sheetContext).bottom + 24),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: <Widget>[Text('Guardar em ${goal.name}', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w900)), const SizedBox(height: 16), TextField(controller: controller, autofocus: true, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Valor', prefixText: 'R\$ ')), const SizedBox(height: 16), VioraButton(label: 'Guardar', onPressed: () => Navigator.of(sheetContext).pop(MoneyInputParser.cents(controller.text)))]),
      ),
    );
    controller.dispose();
    if (value == null || !context.mounted) {
      return;
    }
    await context.read<GoalsCubit>().deposit(goalId: goal.id, amountCents: value);
  }
}
