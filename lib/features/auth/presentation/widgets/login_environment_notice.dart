import 'package:flutter/material.dart';

final class LoginEnvironmentNotice extends StatelessWidget {
  const LoginEnvironmentNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.20),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.16),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Icon(
            Icons.shield_outlined,
            color: Colors.white,
            size: 21,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Ambiente 100% fictício. Nenhuma operação envolve dinheiro ou dados bancários reais.',
              style: TextStyle(
                color: Colors.white.withValues(alpha: 0.90),
                fontSize: 12,
                height: 1.45,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
