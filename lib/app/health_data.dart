import 'package:flutter/material.dart';

/// Health App Data Models and Sample Data

class HealthStats {
  final int steps;
  final int stepsGoal;
  final double hydration;
  final double hydrationGoal;
  final int sleepMinutes;
  final int sleepQuality;
  final int heartRate;
  final int caloriesBurned;
  final int caloriesGoal;
  final int activeMinutes;
  final double distance;

  const HealthStats({
    this.steps = 8432,
    this.stepsGoal = 10000,
    this.hydration = 1.5,
    this.hydrationGoal = 3.0,
    this.sleepMinutes = 440,
    this.sleepQuality = 84,
    this.heartRate = 72,
    this.caloriesBurned = 1200,
    this.caloriesGoal = 2000,
    this.activeMinutes = 45,
    this.distance = 5.2,
  });

  double get stepsProgress => steps / stepsGoal;
  double get hydrationProgress => hydration / hydrationGoal;
  double get caloriesProgress => caloriesBurned / caloriesGoal;
  String get sleepFormatted {
    final hours = sleepMinutes ~/ 60;
    final mins = sleepMinutes % 60;
    return '${hours}h ${mins}m';
  }
}

class Workout {
  final String id;
  final String name;
  final String nextMove;
  final int durationSeconds;
  final String type;
  final IconData icon;
  final Color color;

  const Workout({
    required this.id,
    required this.name,
    required this.nextMove,
    this.durationSeconds = 30,
    this.type = 'Bodyweight',
    this.icon = Icons.fitness_center,
    this.color = const Color(0xFF17CF17),
  });
}

class Meal {
  final String id;
  final String name;
  final String portion;
  final int calories;
  final String mealType;
  final bool isLogged;

  const Meal({
    required this.id,
    required this.name,
    required this.portion,
    required this.calories,
    required this.mealType,
    this.isLogged = false,
  });
}

class WaterEntry {
  final String id;
  final double amount;
  final DateTime time;

  const WaterEntry({
    required this.id,
    required this.amount,
    required this.time,
  });
}

class Achievement {
  final String id;
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final bool isUnlocked;
  final double progress;

  const Achievement({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    this.isUnlocked = false,
    this.progress = 0.0,
  });
}

class WellnessContent {
  final String id;
  final String title;
  final String subtitle;
  final String category;
  final int durationMinutes;
  final String imageUrl;

  const WellnessContent({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.durationMinutes,
    this.imageUrl = '',
  });
}

class FoodItem {
  final String id;
  final String name;
  final String portion;
  final int caloriesPer100g;
  final String brand;

  const FoodItem({
    required this.id,
    required this.name,
    required this.portion,
    required this.caloriesPer100g,
    this.brand = '',
  });
}

class UserProfile {
  String id;
  String firstName;
  String lastName;
  String email;
  String memberSince;
  int age;
  double weightKg;
  double heightCm;
  String bloodType;
  String gender;

  UserProfile({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.memberSince,
    required this.age,
    required this.weightKg,
    required this.heightCm,
    required this.bloodType,
    required this.gender,
  });

  String get fullName => '$firstName $lastName';
  String get initials =>
      '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}';
}

/// Sample Data
class HealthSampleData {
  static final UserProfile userProfile = UserProfile(
    id: 'usr_123',
    firstName: 'Alex',
    lastName: 'Johnson',
    email: 'alex.johnson@example.com',
    memberSince: 'June 2023',
    age: 28,
    weightKg: 72.5,
    heightCm: 178.0,
    bloodType: 'O+',
    gender: 'Male',
  );

  static const HealthStats currentStats = HealthStats();

  static final List<Workout> workouts = [
    const Workout(
      id: '1',
      name: 'Mountain Climbers',
      nextMove: 'High Plank Hold',
      durationSeconds: 30,
      type: 'Bodyweight',
      icon: Icons.directions_run,
      color: Color(0xFF17CF17),
    ),
    const Workout(
      id: '2',
      name: 'Jumping Jacks',
      nextMove: 'Burpees',
      durationSeconds: 45,
      type: 'Cardio',
      icon: Icons.sports_gymnastics,
      color: Color(0xFFF97316),
    ),
    const Workout(
      id: '3',
      name: 'Push-ups',
      nextMove: 'Tricep Dips',
      durationSeconds: 60,
      type: 'Strength',
      icon: Icons.fitness_center,
      color: Color(0xFF8B5CF6),
    ),
  ];

  static final List<Meal> meals = [
    const Meal(
      id: '1',
      name: 'Breakfast',
      portion: 'Logged',
      calories: 350,
      mealType: 'breakfast',
      isLogged: true,
    ),
    const Meal(
      id: '2',
      name: 'Lunch',
      portion: 'Logged',
      calories: 520,
      mealType: 'lunch',
      isLogged: true,
    ),
    const Meal(
      id: '3',
      name: 'Dinner',
      portion: 'Not logged yet',
      calories: 0,
      mealType: 'dinner',
      isLogged: false,
    ),
    const Meal(
      id: '4',
      name: 'Snacks',
      portion: 'Logged',
      calories: 150,
      mealType: 'snacks',
      isLogged: true,
    ),
  ];

  static final List<FoodItem> recentFoods = [
    const FoodItem(
      id: '1',
      name: 'Greek Yogurt',
      portion: '1 cup (245g)',
      caloriesPer100g: 59,
      brand: 'Fage 0%',
    ),
    const FoodItem(
      id: '2',
      name: 'Almond Butter Toast',
      portion: '2 slices',
      caloriesPer100g: 180,
      brand: 'Whole Grain',
    ),
    const FoodItem(
      id: '3',
      name: 'Oat Milk Latte',
      portion: '12 oz',
      caloriesPer100g: 45,
      brand: 'No Sugar',
    ),
    const FoodItem(
      id: '4',
      name: 'Chicken Breast',
      portion: '100g',
      caloriesPer100g: 165,
    ),
    const FoodItem(
      id: '5',
      name: 'Avocado',
      portion: '1 unit',
      caloriesPer100g: 230,
    ),
  ];

  static final List<Achievement> achievements = [
    const Achievement(
      id: '1',
      title: '7-Day Streak',
      subtitle: 'Active Now',
      icon: Icons.local_fire_department,
      color: Color(0xFFF97316),
      isUnlocked: true,
      progress: 1.0,
    ),
    const Achievement(
      id: '2',
      title: '10k Steps Club',
      subtitle: 'Platinum Level',
      icon: Icons.directions_walk,
      color: Color(0xFF17CF17),
      isUnlocked: true,
      progress: 1.0,
    ),
    const Achievement(
      id: '3',
      title: 'Hydration Hero',
      subtitle: '80% Progress',
      icon: Icons.water_drop,
      color: Color(0xFF3B82F6),
      isUnlocked: false,
      progress: 0.8,
    ),
    const Achievement(
      id: '4',
      title: 'Early Bird',
      subtitle: 'Locked',
      icon: Icons.wb_sunny,
      color: Color(0xFFEAB308),
      isUnlocked: false,
      progress: 0.0,
    ),
  ];

  static final List<WellnessContent> wellnessContent = [
    const WellnessContent(
      id: '1',
      title: '10-minute Morning Stretch',
      subtitle: 'Start your day with energy',
      category: 'Featured',
      durationMinutes: 10,
    ),
    const WellnessContent(
      id: '2',
      title: 'Deep Sleep Meditation',
      subtitle: 'Relax and unwind',
      category: 'Mindfulness',
      durationMinutes: 25,
    ),
    const WellnessContent(
      id: '3',
      title: 'Power Vinyasa Flow',
      subtitle: 'Energize your body',
      category: 'Yoga',
      durationMinutes: 45,
    ),
  ];

  static final List<Map<String, dynamic>> categories = [
    {
      'name': 'Mindfulness',
      'count': '150+ Sessions',
      'icon': Icons.self_improvement,
    },
    {'name': 'Yoga', 'count': '80+ Classes', 'icon': Icons.accessibility_new},
    {'name': 'Nutrition', 'count': '40+ Guides', 'icon': Icons.restaurant_menu},
  ];
}
