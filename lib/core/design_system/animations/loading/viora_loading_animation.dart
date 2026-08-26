import 'package:flutter/material.dart';

import 'viora_loading_painter.dart';

final class VioraLoadingAnimation extends StatefulWidget {
  const VioraLoadingAnimation({
    this.size = 160,
    this.message,
    super.key,
  });

  final double size;
  final String? message;

  @override
  State<VioraLoadingAnimation> createState() => _VioraLoadingAnimationState();
}

final class _VioraLoadingAnimationState extends State<VioraLoadingAnimation>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.message ?? 'Carregando',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AnimatedBuilder(
            animation: _controller,
            builder: (BuildContext context, Widget? child) {
              return CustomPaint(
                size: Size.square(widget.size),
                painter: VioraLoadingPainter(
                  progress: _controller.value,
                ),
              );
            },
          ),
          if (widget.message case final message?)
            Padding(
              padding: const EdgeInsets.only(top: 18),
              child: _LoadingMessage(
                message: message,
                animation: _controller,
              ),
            ),
        ],
      ),
    );
  }
}

final class _LoadingMessage extends StatelessWidget {
  const _LoadingMessage({
    required this.message,
    required this.animation,
  });

  final String message;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (BuildContext context, Widget? child) {
        final dots = ((animation.value * 4).floor() % 4);
        final suffix = List<String>.filled(dots, '.').join();

        return Text(
          '$message$suffix',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontWeight: FontWeight.w600,
                color: Theme.of(context)
                    .colorScheme
                    .onSurface
                    .withValues(alpha: 0.62),
              ),
        );
      },
    );
  }
}
