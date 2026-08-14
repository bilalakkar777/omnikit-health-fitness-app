import 'package:flutter/material.dart';
import '../health_theme.dart';

class ConnectedDevicesScreen extends StatefulWidget {
  const ConnectedDevicesScreen({super.key});

  @override
  State<ConnectedDevicesScreen> createState() => _ConnectedDevicesScreenState();
}

class _ConnectedDevicesScreenState extends State<ConnectedDevicesScreen> {
  bool _appleHealthEnabled = true;
  bool _myFitnessPalEnabled = false;
  bool _stravaEnabled = true;
  bool _ouraRingEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HealthTheme.background,
      appBar: AppBar(
        title: Text('Connected Devices', style: HealthTheme.headingMedium),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: HealthTheme.primaryGreen.withValues(alpha: 0.1),
              borderRadius: HealthTheme.radiusLarge,
            ),
            child: Row(
              children: [
                const Icon(Icons.info_outline, color: HealthTheme.primaryGreen),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Syncing from connected devices may take up to 5 minutes to reflect in the dashboard.',
                    style: HealthTheme.bodySmall.copyWith(
                      color: HealthTheme.primaryGreen,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _buildDeviceToggle(
            title: 'Apple Health',
            subtitle: 'Sync steps, sleep, and workouts natively',
            icon: Icons.favorite,
            iconColor: Colors.red,
            value: _appleHealthEnabled,
            onChanged: (val) => setState(() => _appleHealthEnabled = val),
          ),
          const SizedBox(height: 12),
          _buildDeviceToggle(
            title: 'Strava',
            subtitle: 'Import run and cycling sessions',
            icon: Icons.directions_run,
            iconColor: Colors.orange,
            value: _stravaEnabled,
            onChanged: (val) => setState(() => _stravaEnabled = val),
          ),
          const SizedBox(height: 12),
          _buildDeviceToggle(
            title: 'MyFitnessPal',
            subtitle: 'Sync nutrition and caloric data',
            icon: Icons.restaurant,
            iconColor: Colors.blue,
            value: _myFitnessPalEnabled,
            onChanged: (val) => setState(() => _myFitnessPalEnabled = val),
          ),
          const SizedBox(height: 12),
          _buildDeviceToggle(
            title: 'Oura Ring',
            subtitle: 'Import advanced sleep metrics',
            icon: Icons.watch,
            iconColor: Colors.grey[800]!,
            value: _ouraRingEnabled,
            onChanged: (val) => setState(() => _ouraRingEnabled = val),
          ),
        ],
      ),
    );
  }

  Widget _buildDeviceToggle({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color iconColor,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [HealthTheme.softShadow],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.1),
              borderRadius: HealthTheme.radiusMedium,
            ),
            child: Icon(icon, color: iconColor),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: HealthTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  subtitle,
                  style: HealthTheme.bodySmall.copyWith(fontSize: 11),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: HealthTheme.primaryGreen,
            activeTrackColor: HealthTheme.primaryGreen.withValues(alpha: 0.3),
          ),
        ],
      ),
    );
  }
}
