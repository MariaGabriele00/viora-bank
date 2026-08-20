import 'package:flutter/material.dart';

final class LoginDocumentField extends StatelessWidget {
  const LoginDocumentField({
    required this.controller,
    super.key,
  });

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return TextField(
      key: const Key('documentField'),
      controller: controller,
      keyboardType: TextInputType.number,
      textInputAction: TextInputAction.next,
      decoration: const InputDecoration(
        labelText: 'CPF fictício',
        prefixIcon: Icon(Icons.badge_outlined),
      ),
    );
  }
}
