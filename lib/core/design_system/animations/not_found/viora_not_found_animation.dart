import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:viora_bank/core/design_system/animations/not_found/viora_terminal_machine.dart';
import 'package:viora_bank/core/design_system/animations/not_found/viora_terminal_machine_card.dart';

final class VioraNotFoundAnimation extends StatefulWidget {
  const VioraNotFoundAnimation({
    this.width = 300,
    this.logoAssetPath = 'assets/logo.png',
    super.key,
  });

  final double width;
  final String? logoAssetPath;

  @override
  State<VioraNotFoundAnimation> createState() => _VioraNotFoundAnimationState();
}

final class _VioraNotFoundAnimationState extends State<VioraNotFoundAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 5200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (BuildContext context, Widget? child) {
        final progress = _controller.value;
        final cardProgress = _cardProgress(progress);
        final processing = progress >= 0.30 && progress < 0.58;
        final rejected = progress >= 0.58 && progress < 0.88;

        return SizedBox(
          width: widget.width,
          height: widget.width * 1.18,
          child: Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: <Widget>[
              Positioned(
                top: widget.width * 0.08,
                child: Transform.translate(
                  offset: Offset(
                    _machineShake(progress),
                    0,
                  ),
                  child: VioraTerminalMachine(
                    width: widget.width * 0.78,
                    processing: processing,
                    rejected: rejected,
                    progress: progress,
                    logoAssetPath: widget.logoAssetPath,
                  ),
                ),
              ),
              Positioned(
                bottom: widget.width * 0.01,
                child: Transform.translate(
                  offset: Offset(
                    0,
                    -widget.width * 0.41 * cardProgress,
                  ),
                  child: Transform.rotate(
                    angle: _cardRotation(progress),
                    child: VioraTerminalMachineCard(
                      width: widget.width * 0.52,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  double _cardProgress(double progress) {
    if (progress < 0.08) {
      return 0;
    }

    if (progress < 0.32) {
      return Curves.easeInOutCubic.transform(
        (progress - 0.08) / 0.24,
      );
    }

    if (progress < 0.68) {
      return 1;
    }

    if (progress < 0.92) {
      return 1 -
          Curves.easeOutCubic.transform(
            (progress - 0.68) / 0.24,
          );
    }

    return 0;
  }

  double _machineShake(double progress) {
    if (progress < 0.58 || progress > 0.67) {
      return 0;
    }

    final value = (progress - 0.58) / 0.09;

    return math.sin(value * math.pi * 5) * (1 - value) * 2.4;
  }

  double _cardRotation(double progress) {
    if (progress < 0.08) {
      return -0.02;
    }

    if (progress < 0.32) {
      return -0.02 * (1 - ((progress - 0.08) / 0.24));
    }

    if (progress < 0.68) {
      return 0;
    }

    return 0.015;
  }
}
