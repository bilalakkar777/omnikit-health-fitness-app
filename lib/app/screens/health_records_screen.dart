import 'package:flutter/material.dart';
import '../health_theme.dart';

class HealthRecordsScreen extends StatelessWidget {
  const HealthRecordsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HealthTheme.background,
      appBar: AppBar(
        title: Text('Health Records', style: HealthTheme.headingMedium),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildSectionTitle('Recent Vitals'),
          const SizedBox(height: 16),
          _buildRecordCard(
            title: 'Blood Pressure',
            value: '118/72',
            unit: 'mmHg',
            date: 'Today, 8:30 AM',
            icon: Icons.favorite,
            color: Colors.red,
            status: 'Normal',
          ),
          const SizedBox(height: 12),
          _buildRecordCard(
            title: 'Heart Rate',
            value: '68',
            unit: 'bpm',
            date: 'Today, 8:30 AM',
            icon: Icons.monitor_heart,
            color: Colors.pink,
            status: 'Resting',
          ),
          const SizedBox(height: 12),
          _buildRecordCard(
            title: 'Blood Oxygen',
            value: '98',
            unit: '%',
            date: 'Today, 8:30 AM',
            icon: Icons.air,
            color: Colors.blue,
            status: 'Normal',
          ),
          const SizedBox(height: 32),
          _buildSectionTitle('Lab Results'),
          const SizedBox(height: 16),
          _buildLabCard(
            title: 'Comprehensive Metabolic Panel',
            date: 'Oct 12, 2023',
            provider: 'City General Hospital',
          ),
          const SizedBox(height: 12),
          _buildLabCard(
            title: 'Lipid Panel',
            date: 'Oct 12, 2023',
            provider: 'City General Hospital',
          ),
          const SizedBox(height: 32),
          SizedBox(
            width: double.infinity,
            height: 56,
            child: ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add_circle_outline, color: Colors.white),
              label: Text(
                'Add Record manually',
                style: HealthTheme.bodyMedium.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: HealthTheme.primaryGreen,
                shape: RoundedRectangleBorder(
                  borderRadius: HealthTheme.radiusLarge,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: HealthTheme.headingSmall.copyWith(
        color: HealthTheme.textSecondary,
      ),
    );
  }

  Widget _buildRecordCard({
    required String title,
    required String value,
    required String unit,
    required String date,
    required IconData icon,
    required Color color,
    required String status,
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
              color: color.withValues(alpha: 0.1),
              borderRadius: HealthTheme.radiusMedium,
            ),
            child: Icon(icon, color: color, size: 28),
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
                const SizedBox(height: 4),
                Text(date, style: HealthTheme.bodySmall),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.baseline,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(value, style: HealthTheme.headingMedium),
                  const SizedBox(width: 2),
                  Text(unit, style: HealthTheme.bodySmall),
                ],
              ),
              const SizedBox(height: 4),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: HealthTheme.primaryGreen.withValues(alpha: 0.1),
                  borderRadius: HealthTheme.radiusSmall,
                ),
                child: Text(
                  status,
                  style: HealthTheme.bodySmall.copyWith(
                    color: HealthTheme.primaryGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 10,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLabCard({
    required String title,
    required String date,
    required String provider,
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
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: HealthTheme.secondaryGreen.withValues(alpha: 0.15),
              borderRadius: HealthTheme.radiusMedium,
            ),
            child: const Icon(Icons.science, color: HealthTheme.secondaryGreen),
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
                const SizedBox(height: 4),
                Text(provider, style: HealthTheme.bodySmall),
                Text(
                  date,
                  style: HealthTheme.bodySmall.copyWith(
                    color: HealthTheme.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: HealthTheme.textMuted),
        ],
      ),
    );
  }
}
