import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_button.dart';
import 'package:viora_bank/core/formatters/money_input_parser.dart';
import 'package:viora_bank/features/goals/domain/entities/financial_goal.dart';
import 'package:viora_bank/features/goals/presentation/cubit/goals_cubit.dart';

final class GoalDepositSheet extends StatefulWidget {
  const GoalDepositSheet({
    required this.goal,
    super.key,
  });

  final FinancialGoal goal;

  @override
  State<GoalDepositSheet> createState() => _GoalDepositSheetState();
}

final class _GoalDepositSheetState extends State<GoalDepositSheet> {
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        24,
        0,
        24,
        MediaQuery.viewInsetsOf(context).bottom + 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Text(
            'Guardar em ${widget.goal.name}',
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: _amountController,
            keyboardType:
                const TextInputType.numberWithOptions(
              decimal: true,
            ),
            decoration: const InputDecoration(
              labelText: 'Valor',
              prefixText: 'R\$ ',
            ),
          ),
          const SizedBox(height: 18),
          VioraButton(
            label: 'Guardar',
            onPressed: _deposit,
          ),
        ],
      ),
    );
  }

  void _deposit() {
    final amountCents = MoneyInputParser.cents(
      _amountController.text,
    );

    context.read<GoalsCubit>().deposit(
          goalId: widget.goal.id,
          amountCents: amountCents,
        );

    Navigator.of(context).pop();
  }
}
