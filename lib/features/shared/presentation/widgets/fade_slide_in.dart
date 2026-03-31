import 'package:flutter/material.dart';

class FadeSlideIn extends StatelessWidget {
  const FadeSlideIn({
    required this.child,
    super.key,
    this.beginOffset = const Offset(0, 0.06),
    this.duration = const Duration(milliseconds: 550),
  });

  final Widget child;
  final Offset beginOffset;
  final Duration duration;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      duration: duration,
      curve: Curves.easeOutCubic,
      tween: Tween(begin: 0, end: 1),
      builder: (context, value, _) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(
              beginOffset.dx * (1 - value) * 40,
              beginOffset.dy * (1 - value) * 100,
            ),
            child: child,
          ),
        );
      },
    );
  }
}
