import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../health_data.dart';

/// Nutrition & Meal Tracking Screen
class NutritionScreen extends StatefulWidget {
  const NutritionScreen({super.key});

  @override
  State<NutritionScreen> createState() => _NutritionScreenState();
}

class _NutritionScreenState extends State<NutritionScreen> {
  final String _userName = 'Sarah Jones';
  final int _caloriesConsumed = 1020;
  final int _caloriesGoal = 2000;

  // Macro nutrients (in grams)
  final Map<String, Map<String, dynamic>> _macros = {
    'Protein': {'current': 45, 'goal': 80, 'color': const Color(0xFFEC4899)},
    'Carbs': {'current': 120, 'goal': 200, 'color': const Color(0xFFF97316)},
    'Fat': {'current': 35, 'goal': 65, 'color': const Color(0xFF8B5CF6)},
  };

  @override
  Widget build(BuildContext context) {
    final caloriesRemaining = _caloriesGoal - _caloriesConsumed;
    final progress = _caloriesConsumed / _caloriesGoal;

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
                _buildCaloriesCard(caloriesRemaining, progress),
                const SizedBox(height: 24),
                _buildMacrosSection(),
                const SizedBox(height: 24),
                _buildMealsSection(),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.pushNamed(context, '/log-food'),
        backgroundColor: HealthTheme.primaryGreen,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(
          'Log Food',
          style: HealthTheme.buttonText.copyWith(fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildHeader() {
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
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Good morning,', style: HealthTheme.bodySmall),
              Text(_userName, style: HealthTheme.headingMedium),
            ],
          ),
        ),
        CircleAvatar(
          radius: 24,
          backgroundColor: HealthTheme.primaryGreen.withValues(alpha: 0.2),
          child: Text(
            _userName[0],
            style: HealthTheme.headingSmall.copyWith(
              color: HealthTheme.primaryGreen,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCaloriesCard(int remaining, double progress) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusXLarge,
        boxShadow: [HealthTheme.cardShadow],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text('Remaining', style: HealthTheme.bodySmall),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: HealthTheme.primaryGreen.withValues(alpha: 0.15),
                  borderRadius: HealthTheme.radiusRound,
                ),
                child: Text(
                  '${(progress * 100).toInt()}% of goal',
                  style: HealthTheme.bodySmall.copyWith(
                    color: HealthTheme.primaryGreen,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                '$remaining',
                style: HealthTheme.statValue.copyWith(fontSize: 48),
              ),
              const SizedBox(width: 4),
              Text(' kcal', style: HealthTheme.headingSmall),
            ],
          ),
          const SizedBox(height: 8),
          Text('Goal: $_caloriesGoal kcal', style: HealthTheme.bodySmall),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: HealthTheme.radiusSmall,
            child: LinearProgressIndicator(
              value: progress,
              backgroundColor: HealthTheme.primaryGreen.withValues(alpha: 0.15),
              valueColor: AlwaysStoppedAnimation(HealthTheme.primaryGreen),
              minHeight: 10,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMacrosSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Daily Macros', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        Row(
          children: _macros.entries.map((entry) {
            final current = entry.value['current'] as int;
            final goal = entry.value['goal'] as int;
            final color = entry.value['color'] as Color;
            final progress = current / goal;

            return Expanded(
              child: Container(
                margin: EdgeInsets.only(
                  right: entry.key != _macros.keys.last ? 12 : 0,
                ),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: HealthTheme.surface,
                  borderRadius: HealthTheme.radiusLarge,
                  boxShadow: [HealthTheme.softShadow],
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        SizedBox(
                          width: 60,
                          height: 60,
                          child: CircularProgressIndicator(
                            value: progress,
                            strokeWidth: 6,
                            backgroundColor: color.withValues(alpha: 0.15),
                            valueColor: AlwaysStoppedAnimation(color),
                            strokeCap: StrokeCap.round,
                          ),
                        ),
                        Text(
                          '${current}g',
                          style: HealthTheme.bodySmall.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      entry.key,
                      style: HealthTheme.bodySmall.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '/${goal}g',
                      style: HealthTheme.bodySmall.copyWith(
                        color: HealthTheme.textMuted,
                      ),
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

  Widget _buildMealsSection() {
    final meals = HealthSampleData.meals;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Meals', style: HealthTheme.headingSmall),
        const SizedBox(height: 16),
        ...meals.map((meal) => _buildMealCard(meal)),
      ],
    );
  }

  Widget _buildMealCard(Meal meal) {
    final mealIcons = {
      'breakfast': Icons.free_breakfast,
      'lunch': Icons.lunch_dining,
      'dinner': Icons.dinner_dining,
      'snacks': Icons.cookie,
    };

    final mealColors = {
      'breakfast': HealthTheme.accentYellow,
      'lunch': HealthTheme.primaryGreen,
      'dinner': HealthTheme.accentPurple,
      'snacks': HealthTheme.accentOrange,
    };

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [HealthTheme.softShadow],
        border: meal.isLogged
            ? null
            : Border.all(
                color: HealthTheme.textMuted.withValues(alpha: 0.3),
                style: BorderStyle.solid,
              ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: (mealColors[meal.mealType] ?? HealthTheme.primaryGreen)
                  .withValues(alpha: 0.15),
              borderRadius: HealthTheme.radiusMedium,
            ),
            child: Icon(
              mealIcons[meal.mealType] ?? Icons.restaurant,
              color: mealColors[meal.mealType] ?? HealthTheme.primaryGreen,
              size: 24,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: HealthTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: HealthTheme.textPrimary,
                  ),
                ),
                Text(
                  meal.portion,
                  style: HealthTheme.bodySmall.copyWith(
                    color: meal.isLogged
                        ? HealthTheme.primaryGreen
                        : HealthTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          Text(
            '${meal.calories} kcal',
            style: HealthTheme.bodyMedium.copyWith(
              fontWeight: FontWeight.w600,
              color: meal.isLogged
                  ? HealthTheme.textPrimary
                  : HealthTheme.textMuted,
            ),
          ),
          const SizedBox(width: 8),
          Icon(
            meal.isLogged ? Icons.check_circle : Icons.add_circle_outline,
            color: meal.isLogged
                ? HealthTheme.primaryGreen
                : HealthTheme.textMuted,
          ),
        ],
      ),
    );
  }
}
