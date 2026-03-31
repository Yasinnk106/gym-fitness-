import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../../app/theme.dart';

class AnimatedLineChart extends StatelessWidget {
  const AnimatedLineChart({
    required this.values,
    required this.labels,
    super.key,
    this.color = AppColors.accent,
    this.height = 160,
  });

  final List<double> values;
  final List<String> labels;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (context, progress, _) {
        return SizedBox(
          height: height,
          child: Column(
            children: [
              Expanded(
                child: CustomPaint(
                  painter: _LineChartPainter(
                    values: values,
                    progress: progress,
                    color: color,
                  ),
                  child: const SizedBox.expand(),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: labels
                    .map(
                      (label) => Text(
                        label,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _LineChartPainter extends CustomPainter {
  _LineChartPainter({
    required this.values,
    required this.progress,
    required this.color,
  });

  final List<double> values;
  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (values.isEmpty) {
      return;
    }

    final minValue = values.reduce(math.min);
    final maxValue = values.reduce(math.max);
    final span = (maxValue - minValue).abs() < 0.001
        ? 1.0
        : maxValue - minValue;
    final stepX = values.length == 1
        ? size.width
        : size.width / (values.length - 1);
    final points = <Offset>[];

    for (var i = 0; i < values.length; i++) {
      final x = i * stepX;
      final normalized = (values[i] - minValue) / span;
      final y = size.height - (normalized * (size.height - 12) + 6);
      points.add(Offset(x, y));
    }

    final activePointCount = math.max(2, (points.length * progress).ceil());
    final activePoints = points.take(activePointCount).toList();
    final path = Path()..moveTo(activePoints.first.dx, activePoints.first.dy);

    for (var i = 1; i < activePoints.length; i++) {
      final previous = activePoints[i - 1];
      final current = activePoints[i];
      final controlX = (previous.dx + current.dx) / 2;
      path.cubicTo(
        controlX,
        previous.dy,
        controlX,
        current.dy,
        current.dx,
        current.dy,
      );
    }

    final fillPath = Path.from(path)
      ..lineTo(activePoints.last.dx, size.height)
      ..lineTo(activePoints.first.dx, size.height)
      ..close();

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [color.withValues(alpha: 0.28), color.withValues(alpha: 0.02)],
      ).createShader(Offset.zero & size);

    final strokePaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.25)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12);

    canvas.drawPath(fillPath, fillPaint);
    canvas.drawPath(path, glowPaint);
    canvas.drawPath(path, strokePaint);

    for (final point in activePoints) {
      canvas.drawCircle(
        point,
        5,
        Paint()..color = color.withValues(alpha: 0.22),
      );
      canvas.drawCircle(point, 2.6, Paint()..color = Colors.white);
    }
  }

  @override
  bool shouldRepaint(covariant _LineChartPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.values != values ||
        oldDelegate.color != color;
  }
}
