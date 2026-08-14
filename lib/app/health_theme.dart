import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Health App Theme - Light Mode Design with Green Accent
class HealthTheme {
  // Primary Colors
  static const Color background = Color(0xFFF8FAF9); // Light background
  static const Color surface = Color(0xFFFFFFFF); // White card surface
  static const Color surfaceDark = Color(0xFFF0F4F2); // Slightly darker surface

  // Accent Colors
  static const Color primaryGreen = Color(0xFF17CF17); // Primary green accent
  static const Color secondaryGreen = Color(0xFF10B981); // Emerald green
  static const Color accentBlue = Color(0xFF3B82F6); // Blue for hydration
  static const Color accentOrange = Color(0xFFF97316); // Orange for calories
  static const Color accentPurple = Color(0xFF8B5CF6); // Purple for sleep
  static const Color accentPink = Color(0xFFEC4899); // Pink for heart rate
  static const Color accentYellow = Color(
    0xFFEAB308,
  ); // Yellow for achievements

  // Text Colors
  static const Color textPrimary = Color(0xFF1F2937); // Dark text
  static const Color textSecondary = Color(0xFF6B7280); // Grey text
  static const Color textMuted = Color(0xFF9CA3AF); // Muted text
  static const Color textWhite = Color(0xFFFFFFFF); // White text

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF17CF17), Color(0xFF10B981)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient blueGradient = LinearGradient(
    colors: [Color(0xFF3B82F6), Color(0xFF0EA5E9)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient orangeGradient = LinearGradient(
    colors: [Color(0xFFF97316), Color(0xFFFBBF24)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient purpleGradient = LinearGradient(
    colors: [Color(0xFF8B5CF6), Color(0xFFA78BFA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Styles
  static TextStyle get greeting => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );

  static TextStyle get headingLarge => GoogleFonts.inter(
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );

  static TextStyle get headingMedium => GoogleFonts.inter(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );

  static TextStyle get headingSmall => GoogleFonts.inter(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    color: textPrimary,
  );

  static TextStyle get bodyLarge => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w400,
    color: textSecondary,
  );

  static TextStyle get bodyMedium => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: textSecondary,
  );

  static TextStyle get bodySmall => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: textMuted,
  );

  static TextStyle get statValue => GoogleFonts.inter(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: textPrimary,
  );

  static TextStyle get statLabel => GoogleFonts.inter(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: textSecondary,
  );

  static TextStyle get buttonText => GoogleFonts.inter(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: textWhite,
  );

  static TextStyle get chipText => GoogleFonts.inter(
    fontSize: 14,
    fontWeight: FontWeight.w500,
    color: textPrimary,
  );

  // Border Radius
  static BorderRadius get radiusSmall => BorderRadius.circular(8);
  static BorderRadius get radiusMedium => BorderRadius.circular(12);
  static BorderRadius get radiusLarge => BorderRadius.circular(16);
  static BorderRadius get radiusXLarge => BorderRadius.circular(24);
  static BorderRadius get radiusRound => BorderRadius.circular(100);

  // Shadows
  static BoxShadow get cardShadow => BoxShadow(
    color: Colors.black.withValues(alpha: 0.08),
    blurRadius: 16,
    offset: const Offset(0, 4),
  );

  static BoxShadow get softShadow => BoxShadow(
    color: Colors.black.withValues(alpha: 0.04),
    blurRadius: 8,
    offset: const Offset(0, 2),
  );
}
