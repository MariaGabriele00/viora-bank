import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets/viora_card.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';
import 'package:viora_bank/features/goals/presentation/widgets/goal_deposit_sheet.dart';

final class FinancialGoalCard extends StatelessWidget {
  const FinancialGoalCard({
    required this.goal,
    super.key,
  });

  final FinancialGoal goal;

  @override
  Widget build(BuildContext context) {
    return VioraCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              Text(
                goal.emoji,
                style: const TextStyle(fontSize: 28),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  goal.name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            '${CurrencyFormatter.format(goal.current.cents)} de ${CurrencyFormatter.format(goal.target.cents)}',
            style: const TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
            child: LinearProgressIndicator(
              minHeight: 9,
              value: goal.progress,
              backgroundColor: AppColors.primarySoft,
            ),
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: () {
              showModalBottomSheet<void>(
                context: context,
                isScrollControlled: true,
                showDragHandle: true,
                builder: (_) {
                  return GoalDepositSheet(
                    goal: goal,
                  );
                },
              );
            },
            icon: const Icon(Icons.add_rounded),
            label: const Text('Guardar dinheiro'),
          ),
        ],
      ),
    );
  }
}
