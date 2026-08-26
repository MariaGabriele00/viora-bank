import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/app/shell/presentation/pages/shell_page.dart';
import 'package:viora_bank/features/auth/presentation/cubit/login_cubit.dart';
import 'package:viora_bank/features/auth/presentation/cubit/login_state.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_background.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_brand_mark.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_environment_notice.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_form.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_loading_overlay.dart';
import 'package:viora_bank/features/auth/presentation/widgets/login_welcome_content.dart';

final class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

final class _LoginPageState extends State<LoginPage> {
  final _documentController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;

  @override
  void dispose() {
    _documentController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: _handleLoginState,
      child: BlocSelector<LoginCubit, LoginState, bool>(
        selector: (LoginState state) => state is LoginLoading,
        builder: (BuildContext context, bool loading) {
          return Scaffold(
            resizeToAvoidBottomInset: true,
            body: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                const LoginBackground(),
                SafeArea(
                  child: ListView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    padding: const EdgeInsets.fromLTRB(
                      24,
                      26,
                      24,
                      28,
                    ),
                    children: <Widget>[
                      const LoginBrandMark(),
                      const SizedBox(height: 42),
                      const LoginWelcomeContent(),
                      const SizedBox(height: 48),
                      LoginForm(
                        documentController: _documentController,
                        passwordController: _passwordController,
                        obscurePassword: _obscurePassword,
                        onTogglePasswordVisibility: _togglePasswordVisibility,
                        onFillDemo: _fillDemoCredentials,
                        onSubmit: _submit,
                      ),
                      const SizedBox(height: 20),
                      const LoginEnvironmentNotice(),
                    ],
                  ),
                ),
                Positioned.fill(
                  child: LoginLoadingOverlay(
                    visible: loading,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _fillDemoCredentials() {
    _documentController.text = '12345678900';
    _passwordController.text = '1234';
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscurePassword = !_obscurePassword;
    });
  }

  void _submit() {
    context.read<LoginCubit>().submit(
          document: _documentController.text,
          password: _passwordController.text,
        );
  }

  void _handleLoginState(
    BuildContext context,
    LoginState state,
  ) {
    if (state is LoginSuccess) {
      _goToHome(context);
      return;
    }

    if (state is LoginFailure) {
      _showFailure(
        context,
        state.message,
      );
    }
  }

  void _goToHome(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => const ShellPage(),
      ),
    );
  }

  void _showFailure(
    BuildContext context,
    String message,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }
}
