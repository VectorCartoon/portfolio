import 'package:flutter/material.dart';

class AnimatedCardNotifier with ChangeNotifier {
  late Animation<Offset> _animation;
  late AnimationController _controller;
  final TickerProvider vsync;
  final bool reverse;

  AnimatedCardNotifier({required this.vsync, required this.reverse}) {
    _controller = AnimationController(
      vsync: vsync,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _animation = Tween(
      begin: reverse ? const Offset(0, 0.08) : Offset.zero,
      end: reverse ? Offset.zero : const Offset(0, 0.08),
    ).animate(_controller);
  }

  Animation<Offset> get animation => _animation;
  AnimationController get controller => _controller;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
