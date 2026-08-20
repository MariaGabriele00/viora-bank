import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/core/formatters/money_input_parser.dart';
import 'package:viora_bank/features/pix/presentation/pix_cubit.dart';

final class PixPage extends StatefulWidget {
  const PixPage({super.key});

  @override
  State<PixPage> createState() => _PixPageState();
}

final class _PixPageState extends State<PixPage> {
  final _recipient = TextEditingController();
  final _key = TextEditingController();
  final _amount = TextEditingController();

  @override
  void dispose() {
    _recipient.dispose();
    _key.dispose();
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PixCubit, PixState>(
      listener: (BuildContext context, PixState state) {
        if (state is PixFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Enviar Pix')),
        body: BlocBuilder<PixCubit, PixState>(
          builder: (BuildContext context, PixState state) {
            if (state is PixSuccess) {
              return _Receipt(
                recipient: state.transaction.subtitle,
                amountCents: state.transaction.amount.cents,
                onDone: () => Navigator.of(context).pop(),
              );
            }
            final loading = state is PixLoading;
            return ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: <Widget>[
                const VioraCard(
                  child: Row(
                    children: <Widget>[
                      CircleAvatar(
                        backgroundColor: AppColors.primarySoft,
                        child: Icon(Icons.pix_rounded, color: AppColors.primary),
                      ),
                      SizedBox(width: 14),
                      Expanded(
                        child: Text(
                          'Transferência simulada com atualização de saldo e extrato.',
                          style: TextStyle(color: AppColors.muted),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                TextField(
                  key: const Key('pixRecipientField'),
                  controller: _recipient,
                  decoration: const InputDecoration(labelText: 'Nome do destinatário'),
                ),
                const SizedBox(height: 14),
                TextField(
                  key: const Key('pixKeyField'),
                  controller: _key,
                  decoration: const InputDecoration(labelText: 'Chave Pix'),
                ),
                const SizedBox(height: 14),
                TextField(
                  key: const Key('pixAmountField'),
                  controller: _amount,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: const InputDecoration(labelText: 'Valor', prefixText: 'R\$ '),
                ),
                const SizedBox(height: 24),
                VioraButton(
                  key: const Key('pixSubmitButton'),
                  label: loading ? 'Enviando...' : 'Continuar',
                  onPressed: loading ? null : _submit,
                  icon: Icons.arrow_forward_rounded,
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  void _submit() {
    context.read<PixCubit>().transfer(
          recipient: _recipient.text,
          pixKey: _key.text,
          amountCents: MoneyInputParser.cents(_amount.text),
        );
  }
}

final class _Receipt extends StatelessWidget {
  const _Receipt({required this.recipient, required this.amountCents, required this.onDone});

  final String recipient;
  final int amountCents;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const CircleAvatar(
            radius: 38,
            backgroundColor: AppColors.primarySoft,
            child: Icon(Icons.check_rounded, size: 42, color: AppColors.primary),
          ),
          const SizedBox(height: 22),
          Text('Pix enviado', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          Text(CurrencyFormatter.format(amountCents), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w900)),
          const SizedBox(height: 6),
          Text('para $recipient', style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 30),
          VioraButton(label: 'Concluir', onPressed: onDone),
        ],
      ),
    );
  }
}
