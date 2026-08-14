import 'package:flutter/material.dart';
import '../health_theme.dart';

/// Welcome & Onboarding Screen
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.3),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE8F5E9), Color(0xFFF8FAF9)],
          ),
        ),
        child: SafeArea(
          child: Builder(
            builder: (context) {
              final screenH = MediaQuery.of(context).size.height;
              return Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    const Spacer(flex: 1),
                    // Animated Logo/Icon
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Container(
                          width: (screenH * 0.16).clamp(100.0, 140.0),
                          height: (screenH * 0.16).clamp(100.0, 140.0),
                          decoration: BoxDecoration(
                            gradient: HealthTheme.primaryGradient,
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: [
                              BoxShadow(
                                color: HealthTheme.primaryGreen.withValues(
                                  alpha: 0.3,
                                ),
                                blurRadius: 24,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.favorite_rounded,
                            size: 70,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Welcome Text
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          children: [
                            Text(
                              'Your journey to',
                              style: HealthTheme.headingMedium.copyWith(
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                            const SizedBox(height: 4),
                            ShaderMask(
                              shaderCallback: (bounds) => HealthTheme
                                  .primaryGradient
                                  .createShader(bounds),
                              child: Text(
                                'holistic wellness',
                                style: HealthTheme.headingLarge.copyWith(
                                  color: Colors.white,
                                  fontSize: 32,
                                ),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'starts here.',
                              style: HealthTheme.headingMedium.copyWith(
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24),
                        child: Text(
                          'Experience a personalized approach to your health and mindfulness.',
                          textAlign: TextAlign.center,
                          style: HealthTheme.bodyLarge.copyWith(height: 1.6),
                        ),
                      ),
                    ),
                    const Spacer(flex: 2),
                    // Get Started Button
                    FadeTransition(
                      opacity: _fadeAnimation,
                      child: SlideTransition(
                        position: _slideAnimation,
                        child: Column(
                          children: [
                            SizedBox(
                              width: double.infinity,
                              height: 56,
                              child: ElevatedButton(
                                onPressed: () {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    '/main',
                                  );
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: HealthTheme.primaryGreen,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: HealthTheme.radiusLarge,
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  'Get Started',
                                  style: HealthTheme.buttonText,
                                ),
                              ),
                            ),
                            const SizedBox(height: 16),
                            TextButton(
                              onPressed: () {
                                Navigator.pushReplacementNamed(
                                  context,
                                  '/main',
                                );
                              },
                              child: Text(
                                'Already have an account? Log in',
                                style: HealthTheme.bodyMedium.copyWith(
                                  color: HealthTheme.primaryGreen,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
