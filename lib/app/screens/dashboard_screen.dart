import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../health_data.dart';
import '../widgets/health_stat_card.dart';
import '../widgets/bottom_nav_bar.dart';

/// Daily Health Dashboard Screen
class DashboardScreen extends StatefulWidget {
  final Function(int)? onTabChange;

  const DashboardScreen({super.key, this.onTabChange});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    final stats = HealthSampleData.currentStats;

    return Scaffold(
      backgroundColor: HealthTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              _buildHeader(),
              const SizedBox(height: 24),

              // Main Stats Cards
              _buildMainStatsGrid(stats),
              const SizedBox(height: 24),

              // Sleep Quality Card
              _buildSleepCard(stats),
              const SizedBox(height: 24),

              // Nutrition Insight
              _buildNutritionInsight(),
              const SizedBox(height: 24),

              // Quick Actions
              _buildQuickActions(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Good Morning, Alex', style: HealthTheme.greeting),
            const SizedBox(height: 4),
            Text('Thursday, Oct 24', style: HealthTheme.bodySmall),
          ],
        ),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: HealthTheme.surface,
                borderRadius: HealthTheme.radiusMedium,
                boxShadow: [HealthTheme.softShadow],
              ),
              child: Icon(
                Icons.notifications_outlined,
                color: HealthTheme.textSecondary,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            CircleAvatar(
              radius: 22,
              backgroundColor: HealthTheme.primaryGreen.withValues(alpha: 0.2),
              child: Text(
                'A',
                style: HealthTheme.headingSmall.copyWith(
                  color: HealthTheme.primaryGreen,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMainStatsGrid(HealthStats stats) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: HealthStatCard(
                title: 'Heart Rate',
                value: '${stats.heartRate}',
                unit: 'bpm',
                icon: Icons.favorite_rounded,
                color: HealthTheme.accentPink,
                gradient: const LinearGradient(
                  colors: [Color(0xFFEC4899), Color(0xFFF472B6)],
                ),
                onTap: () => Navigator.pushNamed(context, '/activity-trends'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: HealthStatCard(
                title: 'Steps',
                value: stats.steps.toString().replaceAllMapped(
                  RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                  (Match m) => '${m[1]},',
                ),
                subtitle: '/ ${stats.stepsGoal ~/ 1000},000',
                icon: Icons.directions_walk_rounded,
                color: HealthTheme.primaryGreen,
                progress: stats.stepsProgress,
                onTap: () => Navigator.pushNamed(context, '/activity-trends'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: HealthStatCard(
                title: 'Hydration',
                value: '${stats.hydration}L',
                subtitle: '/ ${stats.hydrationGoal}L',
                icon: Icons.water_drop_rounded,
                color: HealthTheme.accentBlue,
                progress: stats.hydrationProgress,
                onTap: () => Navigator.pushNamed(context, '/water-tracker'),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(child: _buildSleepPreview(stats)),
          ],
        ),
      ],
    );
  }

  Widget _buildSleepPreview(HealthStats stats) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/activity-trends'),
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
                    color: HealthTheme.accentPurple.withValues(alpha: 0.15),
                    borderRadius: HealthTheme.radiusMedium,
                  ),
                  child: Icon(
                    Icons.nightlight_round,
                    color: HealthTheme.accentPurple,
                    size: 20,
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: HealthTheme.primaryGreen.withValues(alpha: 0.15),
                    borderRadius: HealthTheme.radiusSmall,
                  ),
                  child: Text(
                    'Excellent',
                    style: HealthTheme.bodySmall.copyWith(
                      color: HealthTheme.primaryGreen,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text('Sleep Quality', style: HealthTheme.bodySmall),
            const SizedBox(height: 4),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${stats.sleepQuality}',
                  style: HealthTheme.statValue.copyWith(fontSize: 28),
                ),
                Text('/100', style: HealthTheme.bodyMedium),
              ],
            ),
            const SizedBox(height: 4),
            Text(stats.sleepFormatted, style: HealthTheme.bodySmall),
          ],
        ),
      ),
    );
  }

  Widget _buildSleepCard(HealthStats stats) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: HealthTheme.purpleGradient,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [
          BoxShadow(
            color: HealthTheme.accentPurple.withValues(alpha: 0.3),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Sleep Analysis',
                  style: HealthTheme.headingSmall.copyWith(color: Colors.white),
                ),
                const SizedBox(height: 8),
                Text(
                  'You slept ${stats.sleepFormatted} last night with ${stats.sleepQuality}% quality.',
                  style: HealthTheme.bodyMedium.copyWith(
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.bedtime_rounded,
              color: Colors.white,
              size: 32,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutritionInsight() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [HealthTheme.cardShadow],
        border: Border.all(
          color: HealthTheme.primaryGreen.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: HealthTheme.primaryGreen.withValues(alpha: 0.15),
              borderRadius: HealthTheme.radiusMedium,
            ),
            child: Icon(
              Icons.lightbulb_rounded,
              color: HealthTheme.primaryGreen,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Nutrition & Energy Insight',
                  style: HealthTheme.bodySmall.copyWith(
                    color: HealthTheme.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Add chia seeds to your yogurt for an omega-3 boost.',
                  style: HealthTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    final actions = [
      {
        'icon': Icons.fitness_center,
        'label': 'Workout',
        'route': '/workout-player',
        'color': HealthTheme.primaryGreen,
      },
      {
        'icon': Icons.restaurant_menu,
        'label': 'Nutrition',
        'route': '/nutrition',
        'color': HealthTheme.accentOrange,
      },
      {
        'icon': Icons.water_drop,
        'label': 'Water',
        'route': '/water-tracker',
        'color': HealthTheme.accentBlue,
      },
      {
        'icon': Icons.self_improvement,
        'label': 'Wellness',
        'route': '/wellness-library',
        'color': HealthTheme.accentPurple,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Actions', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        Row(
          children: actions.map((action) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: action != actions.last ? 12 : 0,
                ),
                child: GestureDetector(
                  onTap: () {
                    if (action['label'] == 'Wellness' &&
                        widget.onTabChange != null) {
                      widget.onTabChange!(2);
                    } else if (action['label'] == 'Trends' &&
                        widget.onTabChange != null) {
                      widget.onTabChange!(1);
                    } else {
                      Navigator.pushNamed(context, action['route'] as String);
                    }
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: HealthTheme.surface,
                      borderRadius: HealthTheme.radiusMedium,
                      boxShadow: [HealthTheme.softShadow],
                    ),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: (action['color'] as Color).withValues(
                              alpha: 0.15,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            action['icon'] as IconData,
                            color: action['color'] as Color,
                            size: 24,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          action['label'] as String,
                          style: HealthTheme.bodySmall.copyWith(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  void _handleNavigation(int index) {
    if (widget.onTabChange != null) {
      widget.onTabChange!(index);
    } else {
      switch (index) {
        case 0:
          break;
        case 1:
          Navigator.pushNamed(context, '/activity-trends');
          break;
        case 2:
          Navigator.pushNamed(context, '/wellness-library');
          break;
        case 3:
          Navigator.pushNamed(context, '/profile');
          break;
      }
    }
  }
}
