import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../widgets/bottom_nav_bar.dart';
import 'dashboard_screen.dart';
import 'activity_trends_screen.dart';
import 'wellness_library_screen.dart';
import 'profile_screen.dart';

/// App wrapper containing the bottom navigation bar and main screens
class HealthMainScreen extends StatefulWidget {
  const HealthMainScreen({super.key});

  @override
  State<HealthMainScreen> createState() => _HealthMainScreenState();
}

class _HealthMainScreenState extends State<HealthMainScreen> {
  int _selectedIndex = 0;

  void _onTabChange(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HealthTheme.background,
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          DashboardScreen(onTabChange: _onTabChange),
          const ActivityTrendsScreen(isTab: true),
          const WellnessLibraryScreen(isTab: true),
          const ProfileScreen(isTab: true),
        ],
      ),
      bottomNavigationBar: HealthBottomNavBar(
        selectedIndex: _selectedIndex,
        onTap: _onTabChange,
      ),
    );
  }
}
