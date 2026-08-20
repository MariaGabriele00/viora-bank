import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';

final class LoginBackground extends StatelessWidget {
  const LoginBackground({super.key});

  static const double _blurIntensity = 2;
  static const double _imageScale = 1.18;

  @override
  Widget build(BuildContext context) {
    return const ColoredBox(
      color: AppColors.primaryDark,
      child: Stack(
        fit: StackFit.expand,
        children: <Widget>[
          _BackgroundImage(),
          _PinkOverlay(),
          _ContrastGradient(),
        ],
      ),
    );
  }
}

final class _BackgroundImage extends StatelessWidget {
  const _BackgroundImage();

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Transform.scale(
        scale: LoginBackground._imageScale,
        child: ImageFiltered(
          imageFilter: ImageFilter.blur(
            sigmaX: LoginBackground._blurIntensity,
            sigmaY: LoginBackground._blurIntensity,
          ),
          child: Image.asset(
            'assets/image.jpg',
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ),
      ),
    );
  }
}

final class _PinkOverlay extends StatelessWidget {
  const _PinkOverlay();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColors.primary.withValues(alpha: 0.45),
    );
  }
}

final class _ContrastGradient extends StatelessWidget {
  const _ContrastGradient();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: <Color>[
            Colors.black.withValues(alpha: 0.14),
            Colors.transparent,
            Colors.black.withValues(alpha: 0.32),
          ],
          stops: const <double>[0, 0.48, 1],
        ),
      ),
    );
  }
}
