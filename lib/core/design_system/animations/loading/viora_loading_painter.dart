import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';

final class VioraLoadingPainter extends CustomPainter {
  const VioraLoadingPainter({
    required this.progress,
  });

  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final shortestSide = size.shortestSide;
    final pulse = 1 + math.sin(progress * math.pi * 2) * 0.035;

    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.scale(pulse);
    canvas.translate(-center.dx, -center.dy);

    _drawGlow(canvas, center, shortestSide);
    _drawOrbits(canvas, center, shortestSide);
    _drawNodes(canvas, center, shortestSide);
    _drawVioraMark(canvas, center, shortestSide);

    canvas.restore();
  }

  void _drawGlow(
    Canvas canvas,
    Offset center,
    double shortestSide,
  ) {
    final glowRadius = shortestSide * 0.23;

    final paint = Paint()
      ..color = AppColors.primary.withValues(alpha: 0.14)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        18,
      );

    canvas.drawCircle(
      center,
      glowRadius,
      paint,
    );
  }

  void _drawOrbits(
    Canvas canvas,
    Offset center,
    double shortestSide,
  ) {
    final radii = <double>[
      shortestSide * 0.30,
      shortestSide * 0.38,
      shortestSide * 0.45,
    ];

    for (var index = 0; index < radii.length; index++) {
      final radius = radii[index];

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = index == 1 ? 1.4 : 1
        ..color = AppColors.primary.withValues(
          alpha: index == 1 ? 0.24 : 0.12,
        );

      canvas.drawCircle(
        center,
        radius,
        paint,
      );
    }

    final highlightPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round
      ..color = AppColors.primary.withValues(alpha: 0.76);

    final radius = shortestSide * 0.38;

    canvas.drawArc(
      Rect.fromCircle(
        center: center,
        radius: radius,
      ),
      progress * math.pi * 2,
      math.pi * 0.58,
      false,
      highlightPaint,
    );
  }

  void _drawNodes(
    Canvas canvas,
    Offset center,
    double shortestSide,
  ) {
    final configurations = <_NodeConfiguration>[
      _NodeConfiguration(
        radius: shortestSide * 0.30,
        speed: 1,
        offset: 0,
        size: shortestSide * 0.028,
      ),
      _NodeConfiguration(
        radius: shortestSide * 0.38,
        speed: -0.72,
        offset: 1.8,
        size: shortestSide * 0.034,
      ),
      _NodeConfiguration(
        radius: shortestSide * 0.45,
        speed: 0.48,
        offset: 4.1,
        size: shortestSide * 0.024,
      ),
    ];

    for (final configuration in configurations) {
      final angle =
          progress * math.pi * 2 * configuration.speed + configuration.offset;

      final position = Offset(
        center.dx + math.cos(angle) * configuration.radius,
        center.dy + math.sin(angle) * configuration.radius,
      );

      final glowPaint = Paint()
        ..color = AppColors.primary.withValues(alpha: 0.26)
        ..maskFilter = const MaskFilter.blur(
          BlurStyle.normal,
          8,
        );

      canvas.drawCircle(
        position,
        configuration.size * 2.3,
        glowPaint,
      );

      final nodePaint = Paint()..color = AppColors.primary;

      canvas.drawCircle(
        position,
        configuration.size,
        nodePaint,
      );

      final reflectionPaint = Paint()
        ..color = Colors.white.withValues(alpha: 0.82);

      canvas.drawCircle(
        position.translate(
          -configuration.size * 0.28,
          -configuration.size * 0.28,
        ),
        configuration.size * 0.24,
        reflectionPaint,
      );
    }
  }

  void _drawVioraMark(
    Canvas canvas,
    Offset center,
    double shortestSide,
  ) {
    final markSize = shortestSide * 0.22;

    final path = Path()
      ..moveTo(
        center.dx - markSize,
        center.dy - markSize * 0.72,
      )
      ..lineTo(
        center.dx,
        center.dy + markSize,
      )
      ..lineTo(
        center.dx + markSize,
        center.dy - markSize * 0.72,
      );

    final metric = path.computeMetrics().first;

    final reveal =
        Curves.easeInOutCubic.transform((progress * 1.45).clamp(0, 1));

    final visiblePath = metric.extractPath(
      0,
      metric.length * reveal,
    );

    final shadowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = shortestSide * 0.065
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = AppColors.primary.withValues(alpha: 0.18)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        12,
      );

    canvas.drawPath(
      visiblePath,
      shadowPaint,
    );

    final markPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = shortestSide * 0.052
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: <Color>[
          Color(0xFFFF7BA8),
          Color(0xFFE91E63),
          Color(0xFFAD1457),
        ],
      ).createShader(
        Rect.fromCenter(
          center: center,
          width: markSize * 3,
          height: markSize * 3,
        ),
      );

    canvas.drawPath(
      visiblePath,
      markPaint,
    );
  }

  @override
  bool shouldRepaint(
    covariant VioraLoadingPainter oldDelegate,
  ) {
    return oldDelegate.progress != progress;
  }
}

final class _NodeConfiguration {
  const _NodeConfiguration({
    required this.radius,
    required this.speed,
    required this.offset,
    required this.size,
  });

  final double radius;
  final double speed;
  final double offset;
  final double size;
}
