import 'package:flutter/material.dart';

final class LoginWelcomeContent extends StatelessWidget {
  const LoginWelcomeContent({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          'Seu banco pode\nser mais leve.',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                height: 1.02,
                letterSpacing: -1.4,
              ),
        ),
        const SizedBox(height: 14),
        Text(
          'Entre na sua conta Viora e acompanhe sua vida financeira em um só lugar.',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.90),
            fontSize: 15,
            height: 1.5,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
