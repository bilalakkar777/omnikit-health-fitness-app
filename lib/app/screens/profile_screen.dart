import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../health_data.dart';

/// Profile & Achievements Screen
class ProfileScreen extends StatefulWidget {
  final bool isTab;
  const ProfileScreen({super.key, this.isTab = false});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HealthTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                const SizedBox(height: 24),
                _buildProfileCard(),
                const SizedBox(height: 24),
                _buildStatsRow(),
                const SizedBox(height: 24),
                _buildMilestonesSection(),
                const SizedBox(height: 24),
                _buildAccountSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        if (!widget.isTab) ...[
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: HealthTheme.surface,
                borderRadius: HealthTheme.radiusMedium,
                boxShadow: [HealthTheme.softShadow],
              ),
              child: Icon(Icons.arrow_back, color: HealthTheme.textPrimary),
            ),
          ),
          const SizedBox(width: 16),
        ],
        Text('Profile', style: HealthTheme.headingMedium),
        const Spacer(),
        GestureDetector(
          onTap: () {
            Navigator.pushNamed(context, '/edit-profile').then((_) {
              // Refresh when returning from edit screen
              setState(() {});
            });
          },
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: HealthTheme.surface,
              borderRadius: HealthTheme.radiusMedium,
              boxShadow: [HealthTheme.softShadow],
            ),
            child: Icon(Icons.edit_outlined, color: HealthTheme.textSecondary),
          ),
        ),
      ],
    );
  }

  Widget _buildProfileCard() {
    final profile = HealthSampleData.userProfile;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: HealthTheme.primaryGradient,
        borderRadius: HealthTheme.radiusXLarge,
        boxShadow: [
          BoxShadow(
            color: HealthTheme.primaryGreen.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.5),
                width: 3,
              ),
            ),
            child: Center(
              child: Text(
                profile.initials,
                style: HealthTheme.headingLarge.copyWith(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  profile.fullName,
                  style: HealthTheme.headingMedium.copyWith(
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Member since ${profile.memberSince}',
                  style: HealthTheme.bodySmall.copyWith(
                    color: Colors.white.withValues(alpha: 0.8),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    final stats = [
      {'label': 'Active Days', 'value': '128'},
      {'label': 'Calories', 'value': '2.4k'},
      {'label': 'Avg Sleep', 'value': '7.2h'},
    ];

    return Row(
      children: stats.map((stat) {
        return Expanded(
          child: Container(
            margin: EdgeInsets.only(right: stat != stats.last ? 12 : 0),
            padding: const EdgeInsets.symmetric(vertical: 20),
            decoration: BoxDecoration(
              color: HealthTheme.surface,
              borderRadius: HealthTheme.radiusLarge,
              boxShadow: [HealthTheme.softShadow],
            ),
            child: Column(
              children: [
                Text(stat['value']!, style: HealthTheme.headingMedium),
                const SizedBox(height: 4),
                Text(stat['label']!, style: HealthTheme.bodySmall),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildMilestonesSection() {
    final achievements = HealthSampleData.achievements;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Milestones', style: HealthTheme.headingSmall),
            const Spacer(),
            TextButton(
              onPressed: () => Navigator.pushNamed(context, '/achievements'),
              child: Text(
                'See All',
                style: HealthTheme.bodySmall.copyWith(
                  color: HealthTheme.primaryGreen,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.4,
          ),
          itemCount: achievements.length,
          itemBuilder: (context, index) {
            final achievement = achievements[index];
            return _buildAchievementCard(achievement);
          },
        ),
      ],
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
            ? Border.all(color: achievement.color.withValues(alpha: 0.3))
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: achievement.isUnlocked
                      ? achievement.color.withValues(alpha: 0.15)
                      : HealthTheme.surfaceDark,
                  borderRadius: HealthTheme.radiusSmall,
                ),
                child: Icon(
                  achievement.icon,
                  color: achievement.isUnlocked
                      ? achievement.color
                      : HealthTheme.textMuted,
                  size: 20,
                ),
              ),
              const Spacer(),
              if (!achievement.isUnlocked && achievement.progress > 0)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(
                        value: achievement.progress,
                        strokeWidth: 3,
                        backgroundColor: HealthTheme.surfaceDark,
                        valueColor: AlwaysStoppedAnimation(achievement.color),
                      ),
                    ),
                    Text(
                      '${(achievement.progress * 100).toInt()}',
                      style: HealthTheme.bodySmall.copyWith(
                        fontSize: 9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              if (achievement.isUnlocked)
                Icon(Icons.check_circle, color: achievement.color, size: 20),
              if (!achievement.isUnlocked && achievement.progress == 0)
                Icon(
                  Icons.lock_outline,
                  color: HealthTheme.textMuted,
                  size: 18,
                ),
            ],
          ),
          const Spacer(),
          Text(
            achievement.title,
            style: HealthTheme.bodySmall.copyWith(
              fontWeight: FontWeight.w600,
              color: achievement.isUnlocked
                  ? HealthTheme.textPrimary
                  : HealthTheme.textMuted,
            ),
          ),
          Text(
            achievement.subtitle,
            style: HealthTheme.bodySmall.copyWith(
              fontSize: 11,
              color: achievement.isUnlocked
                  ? achievement.color
                  : HealthTheme.textMuted,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountSection(BuildContext context) {
    final items = [
      {'icon': Icons.medical_services_outlined, 'label': 'Health Records'},
      {
        'icon': Icons.watch,
        'label': 'Connected Devices',
        'subtitle': 'Apple Watch',
      },
      {'icon': Icons.settings_outlined, 'label': 'Settings'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Account & Settings', style: HealthTheme.headingSmall),
        const SizedBox(height: 12),
        ...items.map(
          (item) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: HealthTheme.surface,
              borderRadius: HealthTheme.radiusMedium,
              boxShadow: [HealthTheme.softShadow],
            ),
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: HealthTheme.primaryGreen.withValues(alpha: 0.15),
                  borderRadius: HealthTheme.radiusSmall,
                ),
                child: Icon(
                  item['icon'] as IconData,
                  color: HealthTheme.primaryGreen,
                  size: 20,
                ),
              ),
              title: Text(
                item['label'] as String,
                style: HealthTheme.bodyMedium.copyWith(
                  fontWeight: FontWeight.w500,
                ),
              ),
              subtitle: item.containsKey('subtitle')
                  ? Text(
                      item['subtitle'] as String,
                      style: HealthTheme.bodySmall,
                    )
                  : null,
              trailing: Icon(Icons.chevron_right, color: HealthTheme.textMuted),
              onTap: () {
                if (item['label'] == 'Settings') {
                  Navigator.pushNamed(context, '/settings');
                } else if (item['label'] == 'Health Records') {
                  Navigator.pushNamed(context, '/health-records');
                } else if (item['label'] == 'Connected Devices') {
                  Navigator.pushNamed(context, '/connected-devices');
                }
              },
            ),
          ),
        ),
        const SizedBox(height: 16),
        Center(
          child: Text(
            'App Version 2.4.0 (Build 542)',
            style: HealthTheme.bodySmall.copyWith(color: HealthTheme.textMuted),
          ),
        ),
      ],
    );
  }
}
