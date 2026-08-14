import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../health_data.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final achievements = HealthSampleData.achievements;

    return Scaffold(
      backgroundColor: HealthTheme.background,
      appBar: AppBar(
        title: Text('Milestones', style: HealthTheme.headingMedium),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(20),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemCount: achievements.length,
        itemBuilder: (context, index) {
          final achievement = achievements[index];
          return _buildAchievementCard(achievement);
        },
      ),
    );
  }

  Widget _buildAchievementCard(Achievement achievement) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [HealthTheme.softShadow],
        border: achievement.isUnlocked
            ? Border.all(
                color: achievement.color.withValues(alpha: 0.3),
                width: 2,
              )
            : null,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: achievement.isUnlocked
                  ? achievement.color.withValues(alpha: 0.15)
                  : HealthTheme.surfaceDark,
              shape: BoxShape.circle,
            ),
            child: Icon(
              achievement.icon,
              color: achievement.isUnlocked
                  ? achievement.color
                  : HealthTheme.textMuted,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            achievement.title,
            style: HealthTheme.bodyMedium.copyWith(
              fontWeight: FontWeight.bold,
              color: achievement.isUnlocked
                  ? HealthTheme.textPrimary
                  : HealthTheme.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Text(
            achievement.subtitle,
            style: HealthTheme.bodySmall.copyWith(
              color: achievement.isUnlocked
                  ? achievement.color
                  : HealthTheme.textMuted,
            ),
            textAlign: TextAlign.center,
          ),
          const Spacer(),
          if (!achievement.isUnlocked && achievement.progress > 0)
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: achievement.progress,
                backgroundColor: HealthTheme.surfaceDark,
                valueColor: AlwaysStoppedAnimation(achievement.color),
                minHeight: 6,
              ),
            ),
          if (achievement.isUnlocked)
            Icon(Icons.check_circle, color: achievement.color, size: 24),
          if (!achievement.isUnlocked && achievement.progress == 0)
            Icon(Icons.lock_outline, color: HealthTheme.textMuted, size: 24),
        ],
      ),
    );
  }
}
