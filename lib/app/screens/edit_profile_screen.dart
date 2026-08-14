import 'package:flutter/material.dart';
import '../health_theme.dart';
import '../health_data.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late TextEditingController _firstNameController;
  late TextEditingController _lastNameController;
  late TextEditingController _emailController;
  late TextEditingController _ageController;
  late TextEditingController _weightController;
  late TextEditingController _heightController;

  @override
  void initState() {
    super.initState();
    final profile = HealthSampleData.userProfile;
    _firstNameController = TextEditingController(text: profile.firstName);
    _lastNameController = TextEditingController(text: profile.lastName);
    _emailController = TextEditingController(text: profile.email);
    _ageController = TextEditingController(text: profile.age.toString());
    _weightController = TextEditingController(
      text: profile.weightKg.toString(),
    );
    _heightController = TextEditingController(
      text: profile.heightCm.toString(),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _ageController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    super.dispose();
  }

  void _saveProfile() {
    setState(() {
      HealthSampleData.userProfile.firstName = _firstNameController.text;
      HealthSampleData.userProfile.lastName = _lastNameController.text;
      HealthSampleData.userProfile.email = _emailController.text;
      HealthSampleData.userProfile.age =
          int.tryParse(_ageController.text) ?? HealthSampleData.userProfile.age;
      HealthSampleData.userProfile.weightKg =
          double.tryParse(_weightController.text) ??
          HealthSampleData.userProfile.weightKg;
      HealthSampleData.userProfile.heightCm =
          double.tryParse(_heightController.text) ??
          HealthSampleData.userProfile.heightCm;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Profile saved successfully'),
        backgroundColor: HealthTheme.primaryGreen,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: HealthTheme.radiusMedium),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: HealthTheme.background,
      appBar: AppBar(
        title: Text('Edit Profile', style: HealthTheme.headingMedium),
        centerTitle: true,
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: Text(
              'Save',
              style: HealthTheme.bodyMedium.copyWith(
                color: HealthTheme.primaryGreen,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Center(
              child: Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      color: HealthTheme.primaryGreen.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: HealthTheme.primaryGreen,
                        width: 3,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        HealthSampleData.userProfile.initials,
                        style: HealthTheme.headingLarge.copyWith(
                          color: HealthTheme.primaryGreen,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: const BoxDecoration(
                        color: HealthTheme.primaryGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            _buildTextField('First Name', _firstNameController),
            const SizedBox(height: 16),
            _buildTextField('Last Name', _lastNameController),
            const SizedBox(height: 16),
            _buildTextField(
              'Email',
              _emailController,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    'Age',
                    _ageController,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _buildTextField(
                    'Weight (kg)',
                    _weightController,
                    keyboardType: TextInputType.number,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _buildTextField(
                    'Height (cm)',
                    _heightController,
                    keyboardType: TextInputType.number,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: HealthTheme.surface,
                      borderRadius: HealthTheme.radiusMedium,
                      boxShadow: [HealthTheme.softShadow],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Blood Type', style: HealthTheme.bodySmall),
                        Text(
                          HealthSampleData.userProfile.bloodType,
                          style: HealthTheme.bodyLarge,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    TextInputType? keyboardType,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: HealthTheme.surface,
        borderRadius: HealthTheme.radiusMedium,
        boxShadow: [HealthTheme.softShadow],
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: HealthTheme.bodyLarge,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: HealthTheme.bodySmall,
          border: OutlineInputBorder(
            borderRadius: HealthTheme.radiusMedium,
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.transparent,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 12,
          ),
        ),
      ),
    );
  }
}
