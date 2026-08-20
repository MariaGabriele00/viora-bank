import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/features/payments/presentation/cubit/payment_cubit.dart';
import 'package:viora_bank/features/payments/presentation/cubit/payment_state.dart';
import 'package:viora_bank/features/payments/presentation/widgets/payment_form.dart';
import 'package:viora_bank/features/payments/presentation/widgets/payment_receipt.dart';

final class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pagar conta'),
      ),
      body: BlocConsumer<PaymentCubit, PaymentState>(
        listener: (
          BuildContext context,
          PaymentState state,
        ) {
          if (state is PaymentFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
              ),
            );
          }
        },
        builder: (
          BuildContext context,
          PaymentState state,
        ) {
          if (state is PaymentSuccess) {
            return PaymentReceipt(
              transaction: state.transaction,
              onDone: () => Navigator.of(context).pop(),
            );
          }

          return PaymentForm(
            loading: state is PaymentLoading,
          );
        },
      ),
    );
  }
}
