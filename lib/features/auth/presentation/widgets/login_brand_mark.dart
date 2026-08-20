import 'dart:ui';

import 'package:flutter/material.dart';

final class LoginBrandMark extends StatelessWidget {
  const LoginBrandMark({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: 12,
            sigmaY: 12,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.18),
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                SizedBox(
                  width: 40,
                  height: 40,
                  child: Image.asset(
                    'assets/logo.png',
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  width: 1,
                  height: 34,
                  color: Colors.white.withValues(alpha: 0.24),
                ),
                const SizedBox(width: 12),
                const _BrandTypography(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

final class _BrandTypography extends StatelessWidget {
  const _BrandTypography();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text.rich(
          TextSpan(
            children: <InlineSpan>[
              const TextSpan(
                text: 'Viora',
                style: TextStyle(
                  fontWeight: FontWeight.w800,
                ),
              ),
              TextSpan(
                text: 'Bank',
                style: TextStyle(
                  fontWeight: FontWeight.w400,
                  color: Colors.white.withValues(alpha: 0.86),
                ),
              ),
            ],
          ),
          style: const TextStyle(
            color: Colors.white,
            fontSize: 21,
            height: 1,
            letterSpacing: -0.7,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'BANCO DIGITAL',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.58),
            fontSize: 8,
            fontWeight: FontWeight.w700,
            letterSpacing: 2,
          ),
        ),
      ],
    );
  }
}
