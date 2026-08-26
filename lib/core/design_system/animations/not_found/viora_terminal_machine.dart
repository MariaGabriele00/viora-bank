import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/colors/app_colors.dart';

final class VioraTerminalMachine extends StatelessWidget {
  const VioraTerminalMachine({
    required this.width,
    required this.processing,
    required this.rejected,
    required this.progress,
    required this.logoAssetPath,
    super.key,
  });

  final double width;
  final bool processing;
  final bool rejected;
  final double progress;
  final String? logoAssetPath;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: width * 1.02,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(width * 0.12),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: <Color>[
            Color(0xFF3A3438),
            Color(0xFF242024),
            Color(0xFF171416),
          ],
          stops: <double>[
            0,
            0.58,
            1,
          ],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.05),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.26),
            blurRadius: 34,
            offset: const Offset(0, 20),
          ),
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.08),
            blurRadius: 32,
          ),
        ],
      ),
      child: Stack(
        children: <Widget>[
          Positioned.fill(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(width * 0.12),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.center,
                    colors: <Color>[
                      Colors.white.withValues(alpha: 0.07),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(width * 0.075),
            child: Column(
              children: <Widget>[
                _MachineHeader(
                  width: width,
                  logoAssetPath: logoAssetPath,
                ),
                SizedBox(height: width * 0.055),
                Expanded(
                  child: _MachineDisplay(
                    processing: processing,
                    rejected: rejected,
                    progress: progress,
                  ),
                ),
                SizedBox(height: width * 0.065),
                _MachineStatus(
                  width: width,
                  rejected: rejected,
                ),
                SizedBox(height: width * 0.065),
                _MachineSlot(
                  width: width,
                  active: processing || rejected,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final class _MachineHeader extends StatelessWidget {
  const _MachineHeader({
    required this.width,
    required this.logoAssetPath,
  });

  final double width;
  final String? logoAssetPath;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        _buildBrand(),
        SizedBox(width: width * 0.035),
        Text(
          'VIORABANK',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.90),
            fontSize: width * 0.040,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.3,
          ),
        ),
        const Spacer(),
        Icon(
          Icons.contactless_rounded,
          color: Colors.white.withValues(alpha: 0.44),
          size: width * 0.080,
        ),
      ],
    );
  }

  Widget _buildBrand() {
    if (logoAssetPath case final path?) {
      return Container(
        width: width * 0.095,
        height: width * 0.095,
        padding: EdgeInsets.all(width * 0.015),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(width * 0.025),
        ),
        child: Image.asset(
          path,
          fit: BoxFit.contain,
        ),
      );
    }

    return Container(
      width: width * 0.095,
      height: width * 0.095,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(width * 0.025),
      ),
      child: Text(
        'V',
        style: TextStyle(
          color: Colors.white,
          fontSize: width * 0.048,
          fontWeight: FontWeight.w900,
          letterSpacing: -1,
        ),
      ),
    );
  }
}

final class _MachineDisplay extends StatelessWidget {
  const _MachineDisplay({
    required this.processing,
    required this.rejected,
    required this.progress,
  });

  final bool processing;
  final bool rejected;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF090809),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: rejected
              ? const Color(0xFFFF587F).withValues(alpha: 0.34)
              : Colors.white.withValues(alpha: 0.05),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.55),
            blurRadius: 14,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: <Widget>[
          const Positioned.fill(
            child: _DisplayGlass(),
          ),
          Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 220),
              child: _content(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _content() {
    if (rejected) {
      return const _RejectedDisplay();
    }

    if (processing) {
      return _ProcessingDisplay(
        progress: progress,
      );
    }

    return const _IdleDisplay();
  }
}

final class _DisplayGlass extends StatelessWidget {
  const _DisplayGlass();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: <Color>[
              Colors.white.withValues(alpha: 0.08),
              Colors.transparent,
              Colors.white.withValues(alpha: 0.018),
            ],
            stops: const <double>[
              0,
              0.45,
              1,
            ],
          ),
        ),
      ),
    );
  }
}

final class _IdleDisplay extends StatelessWidget {
  const _IdleDisplay();

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey<String>('idle'),
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          Icons.credit_card_rounded,
          color: Colors.white.withValues(alpha: 0.56),
          size: 28,
        ),
        const SizedBox(height: 12),
        Text(
          'APROXIME O CARTÃO',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.62),
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.3,
          ),
        ),
      ],
    );
  }
}

final class _ProcessingDisplay extends StatelessWidget {
  const _ProcessingDisplay({
    required this.progress,
  });

  final double progress;

  @override
  Widget build(BuildContext context) {
    final activeIndex = ((progress * 20).floor()) % 3;

    return Column(
      key: const ValueKey<String>('processing'),
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Row(
          mainAxisSize: MainAxisSize.min,
          children: List<Widget>.generate(
            3,
            (int index) => Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: _Dot(
                active: index == activeIndex,
              ),
            ),
          ),
        ),
        const SizedBox(height: 14),
        const Text(
          'IDENTIFICANDO ROTA',
          style: TextStyle(
            color: Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.3,
          ),
        ),
      ],
    );
  }
}

final class _RejectedDisplay extends StatelessWidget {
  const _RejectedDisplay();

  @override
  Widget build(BuildContext context) {
    return const Column(
      key: ValueKey<String>('rejected'),
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(
          Icons.error_outline_rounded,
          color: Color(0xFFFF648A),
          size: 30,
        ),
        SizedBox(height: 12),
        Text(
          'ROTA INVÁLIDA',
          style: TextStyle(
            color: Color(0xFFFF7F9E),
            fontSize: 13,
            fontWeight: FontWeight.w900,
            letterSpacing: 1,
          ),
        ),
        SizedBox(height: 5),
        Text(
          'ERRO 404',
          style: TextStyle(
            color: Colors.white38,
            fontSize: 9,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.3,
          ),
        ),
      ],
    );
  }
}

final class _Dot extends StatelessWidget {
  const _Dot({
    required this.active,
  });

  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      width: active ? 9 : 7,
      height: active ? 9 : 7,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color:
            active ? AppColors.primary : Colors.white.withValues(alpha: 0.18),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: AppColors.primary.withValues(
              alpha: active ? 0.40 : 0,
            ),
            blurRadius: 8,
          ),
        ],
      ),
    );
  }
}

final class _MachineStatus extends StatelessWidget {
  const _MachineStatus({
    required this.width,
    required this.rejected,
  });

  final double width;
  final bool rejected;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        _Led(
          color: rejected ? const Color(0xFFFF648A) : const Color(0xFF6AD59C),
        ),
        SizedBox(width: width * 0.026),
        Text(
          rejected ? 'FALHA' : 'ONLINE',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.42),
            fontSize: width * 0.030,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.1,
          ),
        ),
        const Spacer(),
        Text(
          'VB-04',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.22),
            fontSize: width * 0.028,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }
}

final class _Led extends StatelessWidget {
  const _Led({
    required this.color,
  });

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 7,
      height: 7,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: color.withValues(alpha: 0.50),
            blurRadius: 7,
            spreadRadius: 1,
          ),
        ],
      ),
    );
  }
}

final class _MachineSlot extends StatelessWidget {
  const _MachineSlot({
    required this.width,
    required this.active,
  });

  final double width;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      width: width * 0.56,
      height: width * 0.080,
      padding: EdgeInsets.all(width * 0.013),
      decoration: BoxDecoration(
        color: const Color(0xFF0C0A0B),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: active
              ? AppColors.primary.withValues(alpha: 0.30)
              : Colors.white.withValues(alpha: 0.05),
        ),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.80),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(999),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: <Color>[
              Colors.black,
              Colors.white.withValues(alpha: 0.07),
            ],
          ),
        ),
      ),
    );
  }
}
