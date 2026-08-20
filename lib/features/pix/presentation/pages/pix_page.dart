import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/features/pix/presentation/cubit/pix_cubit.dart';
import 'package:viora_bank/features/pix/presentation/cubit/pix_state.dart';
import 'package:viora_bank/features/pix/presentation/widgets/pix_form.dart';
import 'package:viora_bank/features/pix/presentation/widgets/pix_receipt.dart';

final class PixPage extends StatelessWidget {
  const PixPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pix'),
      ),
      body: BlocConsumer<PixCubit, PixState>(
        listener: (BuildContext context, PixState state) {
          if (state is PixFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
              ),
            );
          }
        },
        builder: (BuildContext context, PixState state) {
          if (state is PixSuccess) {
            return PixReceipt(
              transaction: state.transaction,
              onDone: () => Navigator.of(context).pop(),
            );
          }

          return PixForm(
            loading: state is PixLoading,
          );
        },
      ),
    );
  }
}
