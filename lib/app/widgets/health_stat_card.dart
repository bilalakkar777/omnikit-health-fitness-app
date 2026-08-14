import 'package:flutter/material.dart';
import '../health_theme.dart';

/// Reusable Health Stat Card Widget
class HealthStatCard extends StatelessWidget {
  final String title;
  final String value;
  final String? unit;
  final String? subtitle;
  final IconData icon;
  final Color color;
  final LinearGradient? gradient;
  final double? progress;
  final VoidCallback? onTap;

  const HealthStatCard({
    super.key,
    required this.title,
    required this.value,
    this.unit,
    this.subtitle,
    required this.icon,
    required this.color,
    this.gradient,
    this.progress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: HealthTheme.surface,
          borderRadius: HealthTheme.radiusLarge,
          boxShadow: [HealthTheme.cardShadow],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    gradient: gradient,
                    color: gradient == null
                        ? color.withValues(alpha: 0.15)
                        : null,
                    borderRadius: HealthTheme.radiusMedium,
                  ),
                  child: Icon(
                    icon,
                    color: gradient != null ? Colors.white : color,
                    size: 20,
                  ),
                ),
                const Spacer(),
                if (onTap != null)
                  Icon(
                    Icons.chevron_right,
                    color: HealthTheme.textMuted,
                    size: 20,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(title, style: HealthTheme.bodySmall),
            const SizedBox(height: 4),
            Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  value,
                  style: HealthTheme.statValue.copyWith(fontSize: 24),
                ),
                if (unit != null) ...[
                  const SizedBox(width: 2),
                  Text(unit!, style: HealthTheme.bodySmall),
                ],
              ],
            ),
            if (subtitle != null) ...[
              Text(subtitle!, style: HealthTheme.bodySmall),
            ],
            if (progress != null) ...[
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: HealthTheme.radiusSmall,
                child: LinearProgressIndicator(
                  value: progress!.clamp(0.0, 1.0),
                  backgroundColor: color.withValues(alpha: 0.15),
                  valueColor: AlwaysStoppedAnimation(color),
                  minHeight: 6,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
