import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';

final class VioraTerminalMachineCard extends StatelessWidget {
  const VioraTerminalMachineCard({
    required this.width,
    super.key,
  });

  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: width * 0.66,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.09),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Color(0xFFFF8CB5),
              Color(0xFFFF5B91),
              Color(0xFFE92770),
              Color(0xFFB61657),
            ],
            stops: <double>[
              0,
              0.32,
              0.68,
              1,
            ],
          ),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.18),
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.24),
              blurRadius: 30,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(width * 0.09),
          child: Stack(
            children: <Widget>[
              const Positioned.fill(
                child: _CardBackground(),
              ),
              Positioned(
                top: width * 0.07,
                left: width * 0.075,
                right: width * 0.075,
                child: _CardTop(
                  width: width,
                ),
              ),
              Positioned(
                left: width * 0.075,
                bottom: width * 0.20,
                child: Text(
                  '••••  4821',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.86),
                    fontSize: width * 0.066,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              Positioned(
                left: width * 0.075,
                right: width * 0.075,
                bottom: width * 0.065,
                child: _CardBrand(
                  width: width,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _CardTop extends StatelessWidget {
  const _CardTop({
    required this.width,
  });

  final double width;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        _EmvChip(
          width: width * 0.20,
        ),
        const Spacer(),
        Icon(
          Icons.contactless_rounded,
          color: Colors.white.withValues(alpha: 0.86),
          size: width * 0.13,
        ),
      ],
    );
  }
}

final class _CardBrand extends StatelessWidget {
  const _CardBrand({
    required this.width,
  });

  final double width;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: <Widget>[
        Expanded(
          child: Text(
            'VioraBank',
            maxLines: 1,
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.085,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.7,
            ),
          ),
        ),
        SizedBox(width: width * 0.04),
        Text(
          'V',
          style: TextStyle(
            color: Colors.white,
            fontSize: width * 0.115,
            fontWeight: FontWeight.w900,
            fontStyle: FontStyle.italic,
            height: 0.9,
          ),
        ),
      ],
    );
  }
}

final class _CardBackground extends StatelessWidget {
  const _CardBackground();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Colors.white.withValues(alpha: 0.18),
            Colors.transparent,
            Colors.transparent,
            Colors.white.withValues(alpha: 0.04),
          ],
          stops: const <double>[
            0,
            0.30,
            0.72,
            1,
          ],
        ),
      ),
    );
  }
}

final class _EmvChip extends StatelessWidget {
  const _EmvChip({
    required this.width,
  });

  final double width;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: width * 0.72,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(width * 0.11),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Color(0xFFFFE7A1),
              Color(0xFFCAA04A),
              Color(0xFFFFDE7D),
            ],
          ),
          border: Border.all(
            color: const Color(0xFF9A7733),
            width: 0.8,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.all(width * 0.10),
          child: CustomPaint(
            painter: _ChipPainter(),
          ),
        ),
      ),
    );
  }
}

final class _ChipPainter extends CustomPainter {
  @override
  void paint(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..color = const Color(0xFF9A7733)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    canvas.drawLine(
      Offset(size.width * 0.50, 0),
      Offset(size.width * 0.50, size.height),
      paint,
    );

    canvas.drawLine(
      Offset(0, size.height * 0.50),
      Offset(size.width, size.height * 0.50),
      paint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: size.center(Offset.zero),
          width: size.width * 0.46,
          height: size.height * 0.46,
        ),
        const Radius.circular(2),
      ),
      paint,
    );
  }

  @override
  bool shouldRepaint(
    covariant _ChipPainter oldDelegate,
  ) {
    return false;
  }
}
