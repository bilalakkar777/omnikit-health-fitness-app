import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../health_data.dart';

/// Log Food & Search Screen
class LogFoodScreen extends StatefulWidget {
  const LogFoodScreen({super.key});

  @override
  State<LogFoodScreen> createState() => _LogFoodScreenState();
}

class _LogFoodScreenState extends State<LogFoodScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HealthTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSearchBar(),
                    const SizedBox(height: 24),
                    _buildQuickActions(),
                    const SizedBox(height: 24),
                    _buildRecentSection(),
                    const SizedBox(height: 24),
                    _buildFrequentSection(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Row(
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
          Text('Log Food', style: HealthTheme.headingMedium),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusLarge,
        boxShadow: [HealthTheme.cardShadow],
      ),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _searchQuery = value),
        decoration: InputDecoration(
          hintText: 'Search food or scan barcode...',
          hintStyle: HealthTheme.bodyMedium.copyWith(
            color: HealthTheme.textMuted,
          ),
          prefixIcon: Icon(Icons.search, color: HealthTheme.textMuted),
          suffixIcon: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_searchQuery.isNotEmpty)
                GestureDetector(
                  onTap: () {
                    _searchController.clear();
                    setState(() => _searchQuery = '');
                  },
                  child: Icon(Icons.close, color: HealthTheme.textMuted),
                ),
              Container(
                margin: const EdgeInsets.all(8),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: HealthTheme.primaryGreen.withValues(alpha: 0.15),
                  borderRadius: HealthTheme.radiusMedium,
                ),
                child: Icon(
                  Icons.qr_code_scanner,
                  color: HealthTheme.primaryGreen,
                  size: 20,
                ),
              ),
            ],
          ),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 16,
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(
          child: _buildQuickActionButton(
            icon: Icons.camera_alt,
            label: 'Take Photo',
            color: HealthTheme.accentBlue,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildQuickActionButton(
            icon: Icons.edit_note,
            label: 'Quick Add',
            color: HealthTheme.primaryGreen,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildQuickActionButton(
            icon: Icons.bookmark,
            label: 'My Foods',
            color: HealthTheme.accentPurple,
          ),
        ),
      ],
    );
  }

  Widget _buildQuickActionButton({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16),
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusMedium,
        boxShadow: [HealthTheme.softShadow],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: HealthTheme.bodySmall.copyWith(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }

  Widget _buildRecentSection() {
    final recentFoods = HealthSampleData.recentFoods.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text('Recent', style: HealthTheme.headingSmall),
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
        ...recentFoods.map((food) => _buildFoodItem(food, showBrand: true)),
      ],
    );
  }

  Widget _buildFrequentSection() {
    final frequentFoods = HealthSampleData.recentFoods.skip(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Frequent', style: HealthTheme.headingSmall),
        const SizedBox(height: 12),
        ...frequentFoods.map((food) => _buildFoodItem(food, showBrand: false)),
      ],
    );
  }

  Widget _buildFoodItem(FoodItem food, {bool showBrand = true}) {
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
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: HealthTheme.primaryGreen.withValues(alpha: 0.15),
              borderRadius: HealthTheme.radiusMedium,
            ),
            child: Icon(Icons.restaurant, color: HealthTheme.primaryGreen),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  food.name,
                  style: HealthTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: HealthTheme.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  showBrand && food.brand.isNotEmpty
                      ? '${food.portion} • ${food.brand}'
                      : '${food.caloriesPer100g} kcal / ${food.portion}',
                  style: HealthTheme.bodySmall,
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('${food.name} added'),
                  backgroundColor: HealthTheme.primaryGreen,
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: HealthTheme.radiusMedium,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: HealthTheme.primaryGreen.withValues(alpha: 0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.add, color: HealthTheme.primaryGreen, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
