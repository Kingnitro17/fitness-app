import 'package:flutter/material.dart';

class AppColors {
  // Light Theme Colors
  static const Color lightBgPrimary = Color(0xFFFFFFFF);
  static const Color lightBgSecondary = Color(0xFFF8F9FA);
  static const Color lightTextPrimary = Color(0xFF2C353C);
  static const Color lightTextSecondary = Color(0xFF513427);
  static const Color lightBorder = Color(0xFFCEB5B1);

  // Dark Theme Colors
  static const Color darkBgPrimary = Color(0xFF000000);
  static const Color darkBgSecondary = Color(0xFF1A1A1A);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFCEB5B1);
  static const Color darkBorder = Color(0xFF2C353C);

  // Shared Core Colors
  static const Color primary = Color(0xFFDABD13);
  static const Color secondary = Color(0xFFFED800);
  static const Color blueAccent = Color(0xFF0F85EA);
  static const Color tealAccent = Color(0xFF337287);
  static const Color muted = Color(0xFFA06D57);
  static const Color mustard = Color(0xFFB49923);

  // Light Mode Shared Dark
  static const Color darkBaseLight = Color(0xFF2C353C);
  // Dark Mode Shared Dark
  static const Color darkBaseDark = Color(0xFF1A1A1A);

  // Gradients - Light
  static const LinearGradient lightGradientPrimary = LinearGradient(
    colors: [Color(0xFF2C353C), Color(0xFF0F85EA)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Gradients - Dark
  static const LinearGradient darkGradientPrimary = LinearGradient(
    colors: [Color(0xFF000000), Color(0xFF2C353C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientAccent = LinearGradient(
    colors: [Color(0xFFDABD13), Color(0xFFFED800)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient gradientGold = LinearGradient(
    colors: [Color(0xFFDABD13), Color(0xFFB49923)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  // Transparent / Glassmorphism specific utilities
  static Color glassBackground(bool isDark) =>
      isDark ? const Color(0xFF000000).withValues(alpha: 0.45) : const Color(0xFFFFFFFF).withValues(alpha: 0.45);

  static Color glassBorder(bool isDark) =>
      isDark ? const Color(0xFFFFFFFF).withValues(alpha: 0.08) : const Color(0xFF000000).withValues(alpha: 0.08);
}
