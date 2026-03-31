import 'package:flutter/material.dart';

import '../../../../app/theme.dart';

class AnimatedBarChart extends StatelessWidget {
  const AnimatedBarChart({
    required this.values,
    required this.labels,
    super.key,
    this.color = AppColors.emerald,
    this.height = 150,
  });

  final List<double> values;
  final List<String> labels;
  final Color color;
  final double height;

  @override
  Widget build(BuildContext context) {
    final maxValue = values.fold<double>(
      0,
      (max, value) => value > max ? value : max,
    );

    return SizedBox(
      height: height,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: List.generate(values.length, (index) {
          final value = values[index];
          final ratio = maxValue == 0 ? 0.0 : value / maxValue;

          return Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Column(
                children: [
                  Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: TweenAnimationBuilder<double>(
                        duration: Duration(milliseconds: 400 + index * 80),
                        curve: Curves.easeOutCubic,
                        tween: Tween(begin: 0, end: ratio),
                        builder: (context, animatedRatio, _) {
                          return Container(
                            height: (height - 32) * animatedRatio,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [color, color.withValues(alpha: 0.35)],
                              ),
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: color.withValues(alpha: 0.24),
                                  blurRadius: 18,
                                  offset: const Offset(0, 8),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      labels[index],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 10.5,
                        height: 1,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}
