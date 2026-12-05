import 'package:flutter/material.dart';

class AnimatedXWidget extends StatefulWidget {
  /// Increase this number to play the animation once.
  final int trigger;
  const AnimatedXWidget({super.key, required this.trigger});

  @override
  State<AnimatedXWidget> createState() => _AnimatedXWidgetState();
}

class _AnimatedXWidgetState extends State<AnimatedXWidget>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _scale;
  late final Animation<double> _fade;
  late final Animation<double> _turn;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 800));

    // Pop up big, then settle.
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 0.3, end: 1.3), weight: 40),
      TweenSequenceItem(tween: Tween(begin: 1.3, end: 1.0), weight: 20),
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 40),
    ]).animate(_ctrl);

    // Fully visible, then fade out at the end.
    _fade = TweenSequence<double>([
      TweenSequenceItem(tween: ConstantTween(1.0), weight: 60),
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 0.0), weight: 40),
    ]).animate(_ctrl);

    // A small wobble so it feels different from the heart.
    _turn = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: -0.1, end: 0.1), weight: 50),
      TweenSequenceItem(tween: Tween(begin: 0.1, end: 0.0), weight: 50),
    ]).animate(_ctrl);
  }

  @override
  void didUpdateWidget(AnimatedXWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.trigger != oldWidget.trigger) {
      _ctrl.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (context, child) {
        if (!_ctrl.isAnimating) return const SizedBox.shrink();
        return child!;
      },
      child: Center(
        child: FadeTransition(
          opacity: _fade,
          child: RotationTransition(
            turns: _turn,
            child: ScaleTransition(
              scale: _scale,
              child: const Icon(Icons.close_rounded,
                  size: 140, color: Colors.redAccent),
            ),
          ),
        ),
      ),
    );
  }
}