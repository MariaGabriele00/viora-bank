import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/app_colors.dart';
import 'package:viora_bank/core/design_system/widgets.dart';
import 'package:viora_bank/core/formatters/currency_formatter.dart';
import 'package:viora_bank/core/formatters/money_input_parser.dart';
import 'package:viora_bank/features/payments/presentation/payment_cubit.dart';

final class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

final class _PaymentPageState extends State<PaymentPage> {
  final _barcode = TextEditingController(text: '00190500954014481606906809350314337370000000100');
  final _amount = TextEditingController();

  @override
  void dispose() {
    _barcode.dispose();
    _amount.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PaymentCubit, PaymentState>(
      listener: (BuildContext context, PaymentState state) {
        if (state is PaymentFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('Pagar conta')),
        body: BlocBuilder<PaymentCubit, PaymentState>(
          builder: (BuildContext context, PaymentState state) {
            if (state is PaymentSuccess) {
              return Padding(padding: const EdgeInsets.all(24), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[const CircleAvatar(radius: 38, backgroundColor: AppColors.primarySoft, child: Icon(Icons.check_rounded, color: AppColors.primary, size: 42)), const SizedBox(height: 20), const Text('Pagamento realizado', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)), const SizedBox(height: 8), Text(CurrencyFormatter.format(state.transaction.amount.cents), style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w900)), const SizedBox(height: 28), VioraButton(label: 'Concluir', onPressed: () => Navigator.of(context).pop())]));
            }
            final loading = state is PaymentLoading;
            return ListView(padding: const EdgeInsets.all(20), children: <Widget>[TextField(controller: _barcode, keyboardType: TextInputType.number, maxLines: 3, decoration: const InputDecoration(labelText: 'Código de barras')), const SizedBox(height: 14), TextField(controller: _amount, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Valor', prefixText: 'R\$ ')), const SizedBox(height: 24), VioraButton(label: loading ? 'Pagando...' : 'Pagar', onPressed: loading ? null : () => context.read<PaymentCubit>().pay(barcode: _barcode.text, amountCents: MoneyInputParser.cents(_amount.text)), icon: Icons.check_rounded)]);
          },
        ),
      ),
    );
  }
}
