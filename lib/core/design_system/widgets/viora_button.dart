import 'package:flutter/material.dart';

final class VioraButton extends StatelessWidget {
  const VioraButton({
    required this.label,
    required this.onPressed,
    this.icon,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final buttonStyle = FilledButton.styleFrom(
      minimumSize: const Size.fromHeight(52),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    );

    if (icon == null) {
      return FilledButton(
        onPressed: onPressed,
        style: buttonStyle,
        child: Text(label),
      );
    }

    return FilledButton.icon(
      onPressed: onPressed,
      style: buttonStyle,
      icon: Icon(icon),
      label: Text(label),
    );
  }
}
