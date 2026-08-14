import 'package:flutter/material.dart';
import '../health_theme.dart';

/// Activity Trends Detail Screen
class ActivityTrendsScreen extends StatefulWidget {
  final bool isTab;
  const ActivityTrendsScreen({super.key, this.isTab = false});

  @override
  State<ActivityTrendsScreen> createState() => _ActivityTrendsScreenState();
}

class _ActivityTrendsScreenState extends State<ActivityTrendsScreen> {
  String _selectedPeriod = 'Week';
  final List<String> _periods = ['Day', 'Week', 'Month', 'Year'];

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
                _buildHRVCard(),
                const SizedBox(height: 24),
                _buildDailyMetrics(),
                const SizedBox(height: 24),
                _buildWeekChart(),
                const SizedBox(height: 24),
                _buildDetailedStats(),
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
        Text('Activity Trends', style: HealthTheme.headingMedium),
      ],
    );
  }

  Widget _buildHRVCard() {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: HealthTheme.radiusMedium,
                ),
                child: Icon(Icons.favorite, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 12),
              Text(
                'Heart Rate Variability',
                style: HealthTheme.bodyMedium.copyWith(
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '64',
                style: HealthTheme.statValue.copyWith(
                  color: Colors.white,
                  fontSize: 56,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                'ms',
                style: HealthTheme.headingSmall.copyWith(
                  color: Colors.white.withValues(alpha: 0.8),
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.2),
                  borderRadius: HealthTheme.radiusRound,
                ),
                child: Row(
                  children: [
                    Icon(Icons.arrow_upward, color: Colors.white, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '12%',
                      style: HealthTheme.bodySmall.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            'Avg (24h)',
            style: HealthTheme.bodySmall.copyWith(
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.15),
              borderRadius: HealthTheme.radiusMedium,
            ),
            child: Text(
              'Your HRV is 12% higher than yesterday. This indicates excellent physical recovery and readiness for training.',
              style: HealthTheme.bodySmall.copyWith(
                color: Colors.white.withValues(alpha: 0.95),
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDailyMetrics() {
    final metrics = [
      {
        'label': 'Active Minutes',
        'value': '45 min',
        'icon': Icons.timer,
        'color': HealthTheme.primaryGreen,
      },
      {
        'label': 'Calories Burned',
        'value': '1,200 kcal',
        'icon': Icons.local_fire_department,
        'color': HealthTheme.accentOrange,
      },
      {
        'label': 'Total Distance',
        'value': '5.2 km',
        'icon': Icons.directions_walk,
        'color': HealthTheme.accentBlue,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Daily Metrics', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        Row(
          children: metrics.map((metric) {
            return Expanded(
              child: Container(
                margin: EdgeInsets.only(right: metric != metrics.last ? 12 : 0),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: HealthTheme.surface,
                  borderRadius: HealthTheme.radiusLarge,
                  boxShadow: [HealthTheme.softShadow],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      metric['icon'] as IconData,
                      color: metric['color'] as Color,
                      size: 24,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      metric['value'] as String,
                      style: HealthTheme.headingSmall,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      metric['label'] as String,
                      style: HealthTheme.bodySmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildWeekChart() {
    return Container(
      padding: const EdgeInsets.all(20),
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
              Text('Week Over Week', style: HealthTheme.headingSmall),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  color: HealthTheme.surfaceDark,
                  borderRadius: HealthTheme.radiusRound,
                ),
                child: Row(
                  children: _periods.map((period) {
                    final isSelected = _selectedPeriod == period;
                    return GestureDetector(
                      onTap: () => setState(() => _selectedPeriod = period),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? HealthTheme.primaryGreen
                              : Colors.transparent,
                          borderRadius: HealthTheme.radiusRound,
                        ),
                        child: Text(
                          period,
                          style: HealthTheme.bodySmall.copyWith(
                            color: isSelected
                                ? Colors.white
                                : HealthTheme.textMuted,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          // Simple bar chart
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              _buildBarChartDay('Mon', 0.6),
              _buildBarChartDay('Tue', 0.8),
              _buildBarChartDay('Wed', 0.45),
              _buildBarChartDay('Thu', 0.9),
              _buildBarChartDay('Fri', 0.7),
              _buildBarChartDay('Sat', 0.5),
              _buildBarChartDay('Sun', 0.65),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBarChartDay(String day, double value) {
    final isToday = day == 'Thu';
    return Column(
      children: [
        Container(
          width: 32,
          height: 120 * value,
          decoration: BoxDecoration(
            gradient: isToday
                ? HealthTheme.primaryGradient
                : LinearGradient(
                    colors: [
                      HealthTheme.primaryGreen.withValues(alpha: 0.3),
                      HealthTheme.primaryGreen.withValues(alpha: 0.5),
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
            borderRadius: HealthTheme.radiusSmall,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          day,
          style: HealthTheme.bodySmall.copyWith(
            color: isToday ? HealthTheme.primaryGreen : HealthTheme.textMuted,
            fontWeight: isToday ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildDetailedStats() {
    final stats = [
      {'label': 'Avg Heart Rate', 'value': '72 bpm', 'trend': '+2%'},
      {'label': 'Resting HR', 'value': '58 bpm', 'trend': '-1%'},
      {'label': 'Max HR', 'value': '156 bpm', 'trend': '+5%'},
      {'label': 'Recovery Time', 'value': '12h', 'trend': '-2h'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Detailed Stats', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        ...stats.map(
          (stat) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: HealthTheme.surface,
              borderRadius: HealthTheme.radiusMedium,
              boxShadow: [HealthTheme.softShadow],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(stat['label']!, style: HealthTheme.bodyMedium),
                ),
                Text(
                  stat['value']!,
                  style: HealthTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: HealthTheme.textPrimary,
                  ),
                ),
                const SizedBox(width: 12),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: stat['trend']!.startsWith('+')
                        ? HealthTheme.primaryGreen.withValues(alpha: 0.15)
                        : HealthTheme.accentBlue.withValues(alpha: 0.15),
                    borderRadius: HealthTheme.radiusSmall,
                  ),
                  child: Text(
                    stat['trend']!,
                    style: HealthTheme.bodySmall.copyWith(
                      color: stat['trend']!.startsWith('+')
                          ? HealthTheme.primaryGreen
                          : HealthTheme.accentBlue,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
