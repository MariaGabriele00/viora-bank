import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/core/design_system/widgets/viora_button.dart';
import 'package:viora_bank/features/auth/presentation/cubit/login_cubit.dart';
import 'package:viora_bank/features/auth/presentation/cubit/login_state.dart';

final class LoginButton extends StatelessWidget {
  const LoginButton({
    required this.onSubmit,
    super.key,
  });

  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (LoginState previous, LoginState current) {
        final previousLoading = previous is LoginLoading;
        final currentLoading = current is LoginLoading;
        return previousLoading != currentLoading;
      },
      builder: (BuildContext context, LoginState state) {
        final loading = state is LoginLoading;

        return VioraButton(
          label: loading ? 'Entrando...' : 'Entrar',
          onPressed: loading ? null : onSubmit,
        );
      },
    );
  }
}
