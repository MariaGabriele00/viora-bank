import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_button.dart';
import 'package:viora_bank/core/formatters/money_input_parser.dart';
import 'package:viora_bank/features/payments/presentation/cubit/payment_cubit.dart';

final class PaymentForm extends StatefulWidget {
  const PaymentForm({
    required this.loading,
    super.key,
  });

  final bool loading;

  @override
  State<PaymentForm> createState() => _PaymentFormState();
}

final class _PaymentFormState extends State<PaymentForm> {
  final _barcodeController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  void dispose() {
    _barcodeController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 28),
      children: <Widget>[
        Text(
          'Pague seu boleto fictício',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w900,
              ),
        ),
        const SizedBox(height: 24),
        TextField(
          key: const Key('barcodeField'),
          controller: _barcodeController,
          keyboardType: TextInputType.number,
          textInputAction: TextInputAction.next,
          decoration: const InputDecoration(
            labelText: 'Código de barras',
            prefixIcon: Icon(Icons.barcode_reader),
          ),
        ),
        const SizedBox(height: 14),
        TextField(
          key: const Key('paymentAmountField'),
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
        const SizedBox(height: 24),
        VioraButton(
          key: const Key('paymentSubmitButton'),
          label: widget.loading ? 'Pagando...' : 'Pagar',
          onPressed: widget.loading ? null : _submit,
          icon: Icons.check_rounded,
        ),
      ],
    );
  }

  void _submit() {
    context.read<PaymentCubit>().pay(
          barcode: _barcodeController.text,
          amountCents: MoneyInputParser.cents(
            _amountController.text,
          ),
        );
  }
}
