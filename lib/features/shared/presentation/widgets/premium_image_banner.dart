import 'package:flutter/material.dart';

import '../../../../app/theme.dart';

class PremiumImageBanner extends StatelessWidget {
  const PremiumImageBanner({
    required this.imagePath,
    super.key,
    this.child,
    this.aspectRatio = 16 / 9,
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.accent = AppColors.emerald,
    this.padding = const EdgeInsets.all(16),
    this.alignment = Alignment.center,
    this.fit = BoxFit.cover,
    this.overlayGradient,
  });

  final String imagePath;
  final Widget? child;
  final double aspectRatio;
  final BorderRadius borderRadius;
  final Color accent;
  final EdgeInsetsGeometry padding;
  final Alignment alignment;
  final BoxFit fit;
  final Gradient? overlayGradient;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: AspectRatio(
        aspectRatio: aspectRatio,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColorFiltered(
              colorFilter: const ColorFilter.mode(
                Color(0x220B1017),
                BlendMode.multiply,
              ),
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  accent.withValues(alpha: 0.18),
                  BlendMode.softLight,
                ),
                child: Image.asset(imagePath, fit: fit, alignment: alignment),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient:
                    overlayGradient ??
                    LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0, 0.36, 1],
                      colors: [
                        Colors.black.withValues(alpha: 0.08),
                        Colors.black.withValues(alpha: 0.38),
                        Colors.black.withValues(alpha: 0.9),
                      ],
                    ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  stops: const [0, 0.5, 1],
                  colors: [
                    accent.withValues(alpha: 0.22),
                    Colors.transparent,
                    AppColors.background.withValues(alpha: 0.28),
                  ],
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  center: const Alignment(0.88, -0.95),
                  radius: 1.16,
                  stops: const [0, 0.56],
                  colors: [
                    Colors.white.withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
            if (child != null) Padding(padding: padding, child: child),
          ],
        ),
      ),
    );
  }
}
