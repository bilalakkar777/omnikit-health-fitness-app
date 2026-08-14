import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../health_data.dart';

/// Wellness Library Screen
class WellnessLibraryScreen extends StatefulWidget {
  final bool isTab;
  const WellnessLibraryScreen({super.key, this.isTab = false});

  @override
  State<WellnessLibraryScreen> createState() => _WellnessLibraryScreenState();
}

class _WellnessLibraryScreenState extends State<WellnessLibraryScreen> {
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
                _buildHeader(),
                const SizedBox(height: 24),
                _buildFeaturedSection(),
                const SizedBox(height: 24),
                _buildCategoriesSection(),
                const SizedBox(height: 24),
                _buildRecentSessions(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
        Text('Library', style: HealthTheme.headingMedium),
        const Spacer(),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: HealthTheme.surface,
            borderRadius: HealthTheme.radiusMedium,
            boxShadow: [HealthTheme.softShadow],
          ),
          child: Icon(Icons.search, color: HealthTheme.textSecondary),
        ),
      ],
    );
  }

  Widget _buildFeaturedSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Featured for You', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        Container(
          height: 200,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: HealthTheme.radiusXLarge,
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF667EEA).withValues(alpha: 0.3),
                blurRadius: 24,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -30,
                bottom: -30,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.2),
                        borderRadius: HealthTheme.radiusRound,
                      ),
                      child: Text(
                        '10 min',
                        style: HealthTheme.bodySmall.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '10-minute Morning Stretch',
                      style: HealthTheme.headingMedium.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Start your day with energy',
                      style: HealthTheme.bodyMedium.copyWith(
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                right: 16,
                bottom: 16,
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: const Color(0xFF667EEA),
                    size: 28,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoriesSection() {
    final categories = HealthSampleData.categories;
    final categoryColors = [
      HealthTheme.accentPurple,
      HealthTheme.accentOrange,
      HealthTheme.primaryGreen,
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Explore Categories', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        Row(
          children: List.generate(categories.length, (index) {
            final category = categories[index];
            final color = categoryColors[index];

            return Expanded(
              child: Container(
                margin: EdgeInsets.only(
                  right: index < categories.length - 1 ? 12 : 0,
                ),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: HealthTheme.surface,
                  borderRadius: HealthTheme.radiusLarge,
                  boxShadow: [HealthTheme.softShadow],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: color.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        category['icon'] as IconData,
                        color: color,
                        size: 24,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      category['name'] as String,
                      style: HealthTheme.bodySmall.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      category['count'] as String,
                      style: HealthTheme.bodySmall.copyWith(
                        color: HealthTheme.textMuted,
                        fontSize: 10,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _buildRecentSessions() {
    final sessions = HealthSampleData.wellnessContent.skip(1).toList();
    final sessionColors = [HealthTheme.accentPurple, HealthTheme.accentOrange];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Recent Sessions', style: HealthTheme.headingSmall),
            const Spacer(),
            TextButton(
              onPressed: () {},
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
        ...List.generate(sessions.length, (index) {
          final session = sessions[index];
          final color = sessionColors[index % sessionColors.length];

          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: HealthTheme.surface,
              borderRadius: HealthTheme.radiusLarge,
              boxShadow: [HealthTheme.softShadow],
            ),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [color, color.withValues(alpha: 0.7)],
                    ),
                    borderRadius: HealthTheme.radiusMedium,
                  ),
                  child: Icon(
                    session.category == 'Mindfulness'
                        ? Icons.self_improvement
                        : Icons.accessibility_new,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        session.title,
                        style: HealthTheme.bodyMedium.copyWith(
                          fontWeight: FontWeight.w600,
                          color: HealthTheme.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${session.durationMinutes} min • ${session.category}',
                        style: HealthTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(Icons.play_arrow_rounded, color: color, size: 20),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}
