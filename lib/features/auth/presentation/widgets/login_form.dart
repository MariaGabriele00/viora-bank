import 'package:flutter/material.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_button.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_document_field.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_form_header.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_password_field.dart';

final class LoginForm extends StatelessWidget {
  const LoginForm({
    required this.documentController,
    required this.passwordController,
    required this.obscurePassword,
    required this.onTogglePasswordVisibility,
    required this.onFillDemo,
    required this.onSubmit,
    super.key,
  });

  final TextEditingController documentController;
  final TextEditingController passwordController;
  final bool obscurePassword;
  final VoidCallback onTogglePasswordVisibility;
  final VoidCallback onFillDemo;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(28),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 32,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          const LoginFormHeader(),
          const SizedBox(height: 22),
          LoginDocumentField(
            controller: documentController,
          ),
          const SizedBox(height: 14),
          LoginPasswordField(
            controller: passwordController,
            obscurePassword: obscurePassword,
            onToggleVisibility: onTogglePasswordVisibility,
            onSubmitted: onSubmit,
          ),
          const SizedBox(height: 22),
          LoginButton(
            onSubmit: onSubmit,
          ),
          const SizedBox(height: 8),
          TextButton(
            key: const Key('demoCredentialsButton'),
            onPressed: onFillDemo,
            child: const Text(
              'Usar conta de demonstração',
            ),
          ),
        ],
      ),
    );
  }
}
