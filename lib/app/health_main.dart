import 'package:flutter/material.dart';
import 'health_theme.dart';
import 'screens/health_logo_splash.dart';
import 'screens/onboarding_screen.dart';
import 'screens/health_main_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/workout_player_screen.dart';
import 'screens/water_tracker_screen.dart';
import 'screens/nutrition_screen.dart';
import 'screens/log_food_screen.dart';
import 'screens/activity_trends_screen.dart';
import 'screens/wellness_library_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/settings_screen.dart';
import 'screens/edit_profile_screen.dart';
import 'screens/achievements_screen.dart';
import 'screens/health_records_screen.dart';
import 'screens/connected_devices_screen.dart';

/// Health App Main Entry Point
class HealthApp extends StatelessWidget {
  const HealthApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Health Dashboard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: HealthTheme.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: HealthTheme.background,
          elevation: 0,
          iconTheme: IconThemeData(color: HealthTheme.textPrimary),
        ),
        colorScheme: ColorScheme.light(
          primary: HealthTheme.primaryGreen,
          secondary: HealthTheme.secondaryGreen,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const HealthLogoSplash(),
        '/onboarding': (context) => const OnboardingScreen(),
        '/main': (context) => const HealthMainScreen(),
        '/dashboard': (context) => const DashboardScreen(),
        '/workout-player': (context) => const WorkoutPlayerScreen(),
        '/water-tracker': (context) => const WaterTrackerScreen(),
        '/nutrition': (context) => const NutritionScreen(),
        '/log-food': (context) => const LogFoodScreen(),
        '/activity-trends': (context) => const ActivityTrendsScreen(),
        '/wellness-library': (context) => const WellnessLibraryScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/settings': (context) => const SettingsScreen(),
        '/edit-profile': (context) => const EditProfileScreen(),
        '/achievements': (context) => const AchievementsScreen(),
        '/health-records': (context) => const HealthRecordsScreen(),
        '/connected-devices': (context) => const ConnectedDevicesScreen(),
      },
    );
  }
}

void main() {
  runApp(const HealthApp());
}
