import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_button.dart';
import 'package:viora_bank/core/formatters/money_input_parser.dart';
import 'package:viora_bank/features/pix/presentation/cubit/pix_cubit.dart';

final class PixForm extends StatefulWidget {
  const PixForm({
    required this.loading,
    super.key,
  });

  final bool loading;

  @override
  State<PixForm> createState() => _PixFormState();
}

final class _PixFormState extends State<PixForm> {
  final _recipientController = TextEditingController();
  final _pixKeyController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _recipientController.dispose();
    _pixKeyController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
      children: <Widget>[
        Text(
          'Para quem você quer enviar?',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
              ),
        ),
        const SizedBox(height: 24),
        TextField(
          key: const Key('pixRecipientField'),
          controller: _recipientController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Nome do destinatário',
            prefixIcon: Icon(Icons.person_outline),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          key: const Key('pixKeyField'),
          controller: _pixKeyController,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Chave Pix',
            prefixIcon: Icon(Icons.pix_rounded),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          key: const Key('pixAmountField'),
          controller: _amountController,
          keyboardType: const TextInputType.numberWithOptions(
            decimal: true,
          ),
          decoration: const InputDecoration(
            labelText: 'Valor',
            prefixText: 'R\$ ',
          ),
        ),
        const SizedBox(height: 24),
        VioraButton(
          key: const Key('pixSubmitButton'),
          label: widget.loading ? 'Enviando...' : 'Continuar',
          onPressed: widget.loading ? null : _submit,
          icon: Icons.arrow_forward_rounded,
        ),
      ],
    );
  }

  void _submit() {
    context.read<PixCubit>().transfer(
          recipient: _recipientController.text,
          pixKey: _pixKeyController.text,
          amountCents: MoneyInputParser.cents(
            _amountController.text,
          ),
        );
  }
}
