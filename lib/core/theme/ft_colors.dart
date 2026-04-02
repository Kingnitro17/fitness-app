import 'package:flutter/material.dart';

/// Future Times — Unified Design Color System
/// Primary: Electric Blue #0073E6 | Accent: Golden Yellow #F6AF3C | Dark: Navy #0B1120
class FTColors {
  // ── Core Brand ──────────────────────────────────────────────────────────────
  static const Color blue        = Color(0xFF0073E6);
  static const Color blueLight   = Color(0xFF3391FF);
  static const Color blueDark    = Color(0xFF0056B3);
  static const Color yellow      = Color(0xFFF6AF3C);
  static const Color yellowLight = Color(0xFFFFCC70);
  static const Color yellowDark  = Color(0xFFD4912A);

  // ── Dark Backgrounds ────────────────────────────────────────────────────────
  static const Color navy        = Color(0xFF0B1120);
  static const Color navyCard    = Color(0xFF111B2E);
  static const Color navyElevated= Color(0xFF172135);
  static const Color navyBorder  = Color(0xFF1E2D45);

  // ── Text ────────────────────────────────────────────────────────────────────
  static const Color textPrimary   = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF8BA0BE);
  static const Color textMuted     = Color(0xFF4A627A);

  // ── Semantic ────────────────────────────────────────────────────────────────
  static const Color success = Color(0xFF22C55E);
  static const Color error   = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);

  // ── Glass ───────────────────────────────────────────────────────────────────
  static Color glassWhite(double opacity) => Colors.white.withOpacity(opacity);
  static Color glassBlue (double opacity) => blue.withOpacity(opacity);
  static Color glassNavy (double opacity) => navy.withOpacity(opacity);

  // ── Gradients ───────────────────────────────────────────────────────────────
  static const LinearGradient blueGradient = LinearGradient(
    colors: [Color(0xFF0073E6), Color(0xFF3391FF)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient yellowGradient = LinearGradient(
    colors: [Color(0xFFF6AF3C), Color(0xFFFFCC70)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient blueYellowGradient = LinearGradient(
    colors: [Color(0xFF0073E6), Color(0xFFF6AF3C)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient navyGradient = LinearGradient(
    colors: [Color(0xFF0B1120), Color(0xFF172135)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [Color(0xFF0056B3), Color(0xFF0073E6), Color(0xFF0B1120)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    stops: [0.0, 0.4, 1.0],
  );

  // ── Glass decorations ────────────────────────────────────────────────────────
  static BoxDecoration glassCard({
    double blueOpacity = 0.08,
    double borderOpacity = 0.15,
    double radius = 20,
    Color? borderColor,
  }) =>
      BoxDecoration(
        color: Colors.white.withOpacity(blueOpacity),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: borderColor ?? Colors.white.withOpacity(borderOpacity),
          width: 1.5,
        ),
      );

  static BoxDecoration glassCardBlue({double radius = 20}) => BoxDecoration(
        color: blue.withOpacity(0.12),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: blue.withOpacity(0.3),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: blue.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      );

  static BoxDecoration glassCardYellow({double radius = 20}) => BoxDecoration(
        color: yellow.withOpacity(0.12),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: yellow.withOpacity(0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: yellow.withOpacity(0.15),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      );
}
