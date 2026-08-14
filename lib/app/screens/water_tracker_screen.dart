import 'package:flutter/material.dart';
import '../health_theme.dart';

/// Water Intake Tracker Screen
class WaterTrackerScreen extends StatefulWidget {
  const WaterTrackerScreen({super.key});

  @override
  State<WaterTrackerScreen> createState() => _WaterTrackerScreenState();
}

class _WaterTrackerScreenState extends State<WaterTrackerScreen> {
  double _currentIntake = 1.5;
  final double _dailyGoal = 3.0;
  final int _streakDays = 12;
  String _lastDrink = '45m ago';

  final List<Map<String, dynamic>> _quickAddOptions = [
    {'amount': 0.25, 'label': '250ml', 'icon': Icons.local_drink},
    {'amount': 0.33, 'label': '330ml', 'icon': Icons.coffee},
    {'amount': 0.5, 'label': '500ml', 'icon': Icons.water_drop},
    {'amount': 1.0, 'label': '1L', 'icon': Icons.water},
  ];

  void _addWater(double amount) {
    setState(() {
      _currentIntake = (_currentIntake + amount).clamp(0.0, _dailyGoal + 1);
      _lastDrink = 'Just now';
    });
  }

  @override
  Widget build(BuildContext context) {
    final progress = _currentIntake / _dailyGoal;

    return Scaffold(
      backgroundColor: HealthTheme.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAppBar(),
                const SizedBox(height: 32),
                _buildMainProgress(progress),
                const SizedBox(height: 32),
                _buildQuickAdd(),
                const SizedBox(height: 24),
                _buildStats(),
                const SizedBox(height: 24),
                _buildHistory(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar() {
    return Row(
      children: [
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
        Text('Hydration', style: HealthTheme.headingMedium),
      ],
    );
  }

  Widget _buildMainProgress(double progress) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        gradient: HealthTheme.blueGradient,
        borderRadius: HealthTheme.radiusXLarge,
        boxShadow: [
          BoxShadow(
            color: HealthTheme.accentBlue.withValues(alpha: 0.3),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          // Circular Progress
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                width: 180,
                height: 180,
                child: CircularProgressIndicator(
                  value: progress,
                  strokeWidth: 12,
                  backgroundColor: Colors.white.withValues(alpha: 0.3),
                  valueColor: const AlwaysStoppedAnimation(Colors.white),
                  strokeCap: StrokeCap.round,
                ),
              ),
              Column(
                children: [
                  Icon(Icons.water_drop, color: Colors.white, size: 32),
                  const SizedBox(height: 8),
                  Text(
                    '${(_currentIntake * 1000).toInt()}ml',
                    style: HealthTheme.statValue.copyWith(
                      color: Colors.white,
                      fontSize: 36,
                    ),
                  ),
                  Text(
                    '/ ${(_dailyGoal * 1000).toInt()}ml',
                    style: HealthTheme.bodyMedium.copyWith(
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 24),
          Text(
            '${(progress * 100).toInt()}% of your daily goal achieved',
            style: HealthTheme.bodyMedium.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildQuickAdd() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Quick Add', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        Row(
          children: _quickAddOptions.map((option) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: option != _quickAddOptions.last ? 12 : 0,
                ),
                child: GestureDetector(
                  onTap: () => _addWater(option['amount'] as double),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: HealthTheme.surface,
                      borderRadius: HealthTheme.radiusMedium,
                      boxShadow: [HealthTheme.softShadow],
                      border: Border.all(
                        color: HealthTheme.accentBlue.withValues(alpha: 0.2),
                      ),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          option['icon'] as IconData,
                          color: HealthTheme.accentBlue,
                          size: 24,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          option['label'] as String,
                          style: HealthTheme.bodySmall.copyWith(
                            fontWeight: FontWeight.w600,
                            color: HealthTheme.textPrimary,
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

  Widget _buildStats() {
    return Row(
      children: [
        Expanded(
          child: Container(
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
                    Icon(
                      Icons.local_fire_department,
                      color: HealthTheme.accentOrange,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text('Streak', style: HealthTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 8),
                Text('$_streakDays Days', style: HealthTheme.headingSmall),
              ],
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Container(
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
                    Icon(
                      Icons.access_time,
                      color: HealthTheme.accentBlue,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text('Last drink', style: HealthTheme.bodySmall),
                  ],
                ),
                const SizedBox(height: 8),
                Text(_lastDrink, style: HealthTheme.headingSmall),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildHistory() {
    final history = [
      {'time': '2:30 PM', 'amount': '500ml'},
      {'time': '11:00 AM', 'amount': '330ml'},
      {'time': '9:00 AM', 'amount': '250ml'},
      {'time': '7:30 AM', 'amount': '420ml'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Today\'s History', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        ...history.map(
          (entry) => Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: HealthTheme.surface,
              borderRadius: HealthTheme.radiusMedium,
              boxShadow: [HealthTheme.softShadow],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: HealthTheme.accentBlue.withValues(alpha: 0.15),
                    borderRadius: HealthTheme.radiusSmall,
                  ),
                  child: Icon(
                    Icons.water_drop,
                    color: HealthTheme.accentBlue,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(entry['time']!, style: HealthTheme.bodyMedium),
                ),
                Text(
                  entry['amount']!,
                  style: HealthTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: HealthTheme.textPrimary,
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
