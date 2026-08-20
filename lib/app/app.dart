import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:viora_bank/app/dependency_injection/dependency_injection.dart';
import 'package:viora_bank/core/design_system/theme/app_theme.dart';
import 'package:viora_bank/features/auth/presentation/cubit/login_cubit.dart';
import 'package:viora_bank/features/auth/presentation/pages/login_page.dart';

final class VioraBankApp extends StatelessWidget {
  const VioraBankApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'VioraBank',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: BlocProvider<LoginCubit>(
        create: (_) => getIt<LoginCubit>(),
        child: const LoginPage(),
      ),
    );
  }
}
