import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Dark Mode Colors
  static const darkBackground = Color(0xFF1F1B2E);
  static const darkCard = Color(0xFF2D2640);
  static const darkPrimary = Color(0xFF7C3AED);
  static const darkSecondary = Color(0xFF5B21B6);

  // Light Mode Colors
  static const lightBackground = Color(0xFFF8F4FF);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightPrimary = Color(0xFF7C3AED);
  static const lightSecondary = Color(0xFF9333EA);

  // Accent Colors
  static const pink = Color(0xFFFF1B8D);
  static const pinkLight = Color(0xFFFF6B9D);
  static const blue = Color(0xFF4A90E2);
  static const blueDeep = Color(0xFF2E5BFF);
  static const orange = Color(0xFFFF6B4A);
  static const orangeCoral = Color(0xFFFF8C6B);
  static const purple = Color(0xFF9333EA);
  static const purpleDeep = Color(0xFF7C3AED);

  // Gradients
  static const primaryGradient = LinearGradient(
    colors: [Color(0xFF7C3AED), Color(0xFF5B21B6)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const pinkGradient = LinearGradient(
    colors: [Color(0xFFFF1B8D), Color(0xFFFF6B9D)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const blueGradient = LinearGradient(
    colors: [Color(0xFF4A90E2), Color(0xFF2E5BFF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const orangeGradient = LinearGradient(
    colors: [Color(0xFFFF6B4A), Color(0xFFFF8C6B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const goldGradient = LinearGradient(
    colors: [Color(0xFFFFD700), Color(0xFFFFA500)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Text Colors - Dark Mode
  static const darkTextPrimary = Color(0xFFFFFFFF);
  static const darkTextSecondary = Color(0xFFE0D4FF);
  static const darkTextMuted = Color(0xFFA78BFA);

  // Text Colors - Light Mode
  static const lightTextPrimary = Color(0xFF1F1B2E);
  static const lightTextSecondary = Color(0xFF4A4560);
  static const lightTextMuted = Color(0xFF9CA3AF);

  // Status Colors
  static const success = Color(0xFF10B981);
  static const error = Color(0xFFEF4444);
  static const warning = Color(0xFFF59E0B);
  static const info = Color(0xFF3B82F6);

  // Special
  static const online = Color(0xFF10B981);
  static const live = Color(0xFFEF4444);
  static const transparent = Colors.transparent;
  static const white = Colors.white;
  static const black = Colors.black;

  // Opacity variations
  static Color withOpacity(Color color, double opacity) {
    return color.withOpacity(opacity);
  }
}