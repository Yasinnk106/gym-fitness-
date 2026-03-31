import 'package:flutter/material.dart';

import '../../../../app/theme.dart';
import 'surface_card.dart';

class MetricTile extends StatelessWidget {
  const MetricTile({
    required this.label,
    required this.value,
    required this.icon,
    super.key,
    this.tone = AppColors.surface,
    this.caption,
    this.accent = AppColors.accent,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color tone;
  final String? caption;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SurfaceCard(
      padding: const EdgeInsets.all(18),
      color: tone.withValues(alpha: 1),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: accent, size: 20),
          ),
          const SizedBox(height: 18),
          Text(value, style: theme.textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(label, style: theme.textTheme.bodyMedium),
          if (caption != null) ...[
            const SizedBox(height: 14),
            Text(
              caption!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: AppColors.text,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
