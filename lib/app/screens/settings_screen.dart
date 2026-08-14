import 'package:flutter/material.dart';
import '../health_theme.dart';

/// Settings & Preferences Screen
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _dataSharingEnabled = true;
  bool _appleHealthSync = true;
  String _unitSystem = 'Metric';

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
                _buildProfileSection(),
                const SizedBox(height: 24),
                _buildGeneralSection(),
                const SizedBox(height: 24),
                _buildUnitsSection(),
                const SizedBox(height: 24),
                _buildSupportSection(),
                const SizedBox(height: 24),
                _buildFooter(),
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
        Text('Settings', style: HealthTheme.headingMedium),
      ],
    );
  }

  Widget _buildProfileSection() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [HealthTheme.cardShadow],
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              gradient: HealthTheme.primaryGradient,
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                'SJ',
                style: HealthTheme.headingSmall.copyWith(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sarah Jenkins', style: HealthTheme.headingSmall),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: HealthTheme.accentYellow.withValues(alpha: 0.15),
                        borderRadius: HealthTheme.radiusSmall,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star,
                            color: HealthTheme.accentYellow,
                            size: 14,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Premium Member',
                            style: HealthTheme.bodySmall.copyWith(
                              color: HealthTheme.accentYellow,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text('• Since 2023', style: HealthTheme.bodySmall),
                  ],
                ),
              ],
            ),
          ),
          Icon(Icons.chevron_right, color: HealthTheme.textMuted),
        ],
      ),
    );
  }

  Widget _buildGeneralSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('General', style: HealthTheme.headingSmall),
        const SizedBox(height: 12),
        _buildSettingsTile(
          icon: Icons.notifications_outlined,
          title: 'Notifications',
          subtitle: 'Daily check-ins & goal alerts',
          trailing: Switch(
            value: _notificationsEnabled,
            onChanged: (value) => setState(() => _notificationsEnabled = value),
            thumbColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return HealthTheme.primaryGreen;
              }
              return null;
            }),
            activeTrackColor: HealthTheme.primaryGreen.withValues(alpha: 0.5),
          ),
        ),
        _buildSettingsTile(
          icon: Icons.lock_outline,
          title: 'Privacy & Security',
          trailing: Icon(Icons.chevron_right, color: HealthTheme.textMuted),
        ),
        _buildSettingsTile(
          icon: Icons.palette_outlined,
          title: 'App Appearance',
          trailing: Icon(Icons.chevron_right, color: HealthTheme.textMuted),
        ),
      ],
    );
  }

  Widget _buildUnitsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Units & Data', style: HealthTheme.headingSmall),
        const SizedBox(height: 12),
        _buildSettingsTile(
          icon: Icons.straighten,
          title: 'Unit System',
          trailing: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: HealthTheme.surfaceDark,
              borderRadius: HealthTheme.radiusSmall,
            ),
            child: DropdownButton<String>(
              value: _unitSystem,
              underline: const SizedBox(),
              isDense: true,
              items: ['Metric', 'Imperial'].map((unit) {
                return DropdownMenuItem(
                  value: unit,
                  child: Text(
                    unit,
                    style: HealthTheme.bodySmall.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                if (value != null) setState(() => _unitSystem = value);
              },
            ),
          ),
        ),
        _buildSettingsTile(
          icon: Icons.share_outlined,
          title: 'Data Sharing',
          trailing: Switch(
            value: _dataSharingEnabled,
            onChanged: (value) => setState(() => _dataSharingEnabled = value),
            thumbColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return HealthTheme.primaryGreen;
              }
              return null;
            }),
            activeTrackColor: HealthTheme.primaryGreen.withValues(alpha: 0.5),
          ),
        ),
        _buildSettingsTile(
          icon: Icons.favorite_border,
          title: 'Sync with Apple Health',
          trailing: Switch(
            value: _appleHealthSync,
            onChanged: (value) => setState(() => _appleHealthSync = value),
            thumbColor: WidgetStateProperty.resolveWith((states) {
              if (states.contains(WidgetState.selected)) {
                return HealthTheme.primaryGreen;
              }
              return null;
            }),
            activeTrackColor: HealthTheme.primaryGreen.withValues(alpha: 0.5),
          ),
        ),
        _buildSettingsTile(
          icon: Icons.devices,
          title: 'Connected Devices',
          trailing: Icon(Icons.chevron_right, color: HealthTheme.textMuted),
        ),
      ],
    );
  }

  Widget _buildSupportSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Support', style: HealthTheme.headingSmall),
        const SizedBox(height: 12),
        _buildSettingsTile(
          icon: Icons.help_outline,
          title: 'Help Center',
          trailing: Icon(Icons.chevron_right, color: HealthTheme.textMuted),
        ),
        _buildSettingsTile(
          icon: Icons.info_outline,
          title: 'About App',
          trailing: Icon(Icons.chevron_right, color: HealthTheme.textMuted),
        ),
      ],
    );
  }

  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    required Widget trailing,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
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
          child: Icon(icon, color: HealthTheme.primaryGreen, size: 20),
        ),
        title: Text(
          title,
          style: HealthTheme.bodyMedium.copyWith(fontWeight: FontWeight.w500),
        ),
        subtitle: subtitle != null
            ? Text(subtitle, style: HealthTheme.bodySmall)
            : null,
        trailing: trailing,
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [HealthTheme.softShadow],
        border: Border.all(
          color: HealthTheme.primaryGreen.withValues(alpha: 0.2),
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.shield_outlined,
            color: HealthTheme.primaryGreen,
            size: 32,
          ),
          const SizedBox(height: 12),
          Text(
            'Your health data is encrypted and stored securely.',
            textAlign: TextAlign.center,
            style: HealthTheme.bodySmall.copyWith(height: 1.5),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () {},
            child: Text(
              'See our Terms of Service for details.',
              style: HealthTheme.bodySmall.copyWith(
                color: HealthTheme.primaryGreen,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
