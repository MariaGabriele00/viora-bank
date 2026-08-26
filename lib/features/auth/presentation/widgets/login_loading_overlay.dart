import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../core/design_system/animations/loading/viora_loading_animation.dart';

final class LoginLoadingOverlay extends StatelessWidget {
  const LoginLoadingOverlay({
    required this.visible,
    super.key,
  });

  final bool visible;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !visible,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        child: ClipRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(
              sigmaX: 8,
              sigmaY: 8,
            ),
            child: ColoredBox(
              color: Colors.black.withValues(alpha: 0.28),
              child: const Center(
                child: VioraLoadingAnimation(
                  size: 150,
                  message: 'Acessando sua conta',
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
