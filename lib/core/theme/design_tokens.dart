// Design Tokens for Future Times Fitness App
// Brand Colors, Spacing, Typography, Shadows

import 'package:flutter/material.dart';

/// Brand Colors - Premium Fitness Palette
class AppColors {
  // Primary Gradient Colors
  static const Color primaryStart = Color(0xFF667EEA);
  static const Color primaryEnd = Color(0xFF764BA2);
  static const Color accent = Color(0xFFE94B3C);
  static const Color success = Color(0xFF4CAF50);
  static const Color warning = Color(0xFFFF9800);
  
  // Dark Theme - Deep Space
  static const Color darkBackground = Color(0xFF0A0E27);
  static const Color darkSurface = Color(0xFF1A1A2E);
  static const Color darkCard = Color(0xFF16213E);
  static const Color darkElevated = Color(0xFF1F2937);
  
  // Light Theme - Clean & Airy
  static const Color lightBackground = Color(0xFFF8FAFC);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightCard = Color(0xFFFFFFFF);
  static const Color lightElevated = Color(0xFFF1F5F9);
  
  // Text Colors
  static const Color textPrimaryDark = Color(0xFFFFFFFF);
  static const Color textSecondaryDark = Color(0xB3FFFFFF);
  static const Color textTertiaryDark = Color(0x80FFFFFF);
  static const Color textPrimaryLight = Color(0xFF1E293B);
  static const Color textSecondaryLight = Color(0xFF64748B);
  static const Color textTertiaryLight = Color(0xFF94A3B8);
  
  // Utility Colors
  static const Color dividerDark = Color(0x1FFFFFFF);
  static const Color dividerLight = Color(0xFFE2E8F0);
  static const Color overlay = Color(0x80000000);
  static const Color glassBackground = Color(0x20FFFFFF);
  
  // Gradient Definitions
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryStart, primaryEnd],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient darkBackgroundGradient = LinearGradient(
    colors: [primaryStart, primaryEnd, darkBackground],
    stops: [0.0, 0.4, 1.0],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
  
  static LinearGradient glassGradientDark = LinearGradient(
    colors: [
      Colors.white.withOpacity(0.1),
      Colors.white.withOpacity(0.05),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static LinearGradient glassGradientLight = LinearGradient(
    colors: [
      Colors.white.withOpacity(0.8),
      Colors.white.withOpacity(0.6),
    ],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Spacing Tokens - 8px Grid System
class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
  static const double xxxl = 64;
  
  // Component-specific spacing
  static const double cardPadding = 24;
  static const double sectionSpacing = 40;
  static const double screenPadding = 24;
  static const double buttonHeight = 56;
  static const double inputHeight = 56;
  static const double iconSize = 24;
  static const double avatarSize = 80;
}

/// Typography Tokens
class AppTypography {
  static const String fontFamily = 'Poppins';
  static const String secondaryFont = 'Inter';
  
  // Display
  static const double displayLarge = 56;
  static const double displayMedium = 44;
  static const double displaySmall = 36;
  
  // Headlines
  static const double headlineLarge = 32;
  static const double headlineMedium = 28;
  static const double headlineSmall = 24;
  
  // Titles
  static const double titleLarge = 22;
  static const double titleMedium = 18;
  static const double titleSmall = 16;
  
  // Body
  static const double bodyLarge = 16;
  static const double bodyMedium = 14;
  static const double bodySmall = 12;
  
  // Label
  static const double labelLarge = 14;
  static const double labelMedium = 12;
  static const double labelSmall = 11;
  
  // Font Weights
  static const FontWeight weightLight = FontWeight.w300;
  static const FontWeight weightRegular = FontWeight.w400;
  static const FontWeight weightMedium = FontWeight.w500;
  static const FontWeight weightSemiBold = FontWeight.w600;
  static const FontWeight weightBold = FontWeight.w700;
  static const FontWeight weightBlack = FontWeight.w900;
}

/// Shadow Tokens - Elevation System
class AppShadows {
  // Dark Theme Shadows
  static List<BoxShadow> get darkSmall => [
    BoxShadow(
      color: AppColors.primaryStart.withOpacity(0.2),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get darkMedium => [
    BoxShadow(
      color: AppColors.primaryStart.withOpacity(0.3),
      blurRadius: 20,
      offset: const Offset(0, 10),
    ),
    BoxShadow(
      color: AppColors.primaryEnd.withOpacity(0.15),
      blurRadius: 40,
      offset: const Offset(0, 20),
    ),
  ];
  
  static List<BoxShadow> get darkLarge => [
    BoxShadow(
      color: AppColors.primaryStart.withOpacity(0.4),
      blurRadius: 40,
      offset: const Offset(0, 25),
    ),
    BoxShadow(
      color: Colors.white.withOpacity(0.1),
      blurRadius: 60,
      spreadRadius: 10,
    ),
  ];
  
  // Light Theme Shadows
  static List<BoxShadow> get lightSmall => [
    BoxShadow(
      color: Colors.black.withOpacity(0.05),
      blurRadius: 10,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> get lightMedium => [
    BoxShadow(
      color: Colors.black.withOpacity(0.08),
      blurRadius: 20,
      offset: const Offset(0, 10),
    ),
  ];
  
  static List<BoxShadow> get lightLarge => [
    BoxShadow(
      color: Colors.black.withOpacity(0.12),
      blurRadius: 40,
      offset: const Offset(0, 25),
    ),
  ];
  
  // Glow Shadows for Premium Effect
  static List<BoxShadow> get glowPrimary => [
    BoxShadow(
      color: AppColors.primaryStart.withOpacity(0.5),
      blurRadius: 30,
      spreadRadius: 5,
    ),
  ];
  
  static List<BoxShadow> get glowWhite => [
    BoxShadow(
      color: Colors.white.withOpacity(0.4),
      blurRadius: 40,
      spreadRadius: 10,
    ),
  ];
}

/// Animation Tokens
class AppAnimations {
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration verySlow = Duration(milliseconds: 800);
  
  static const Curve easeOut = Curves.easeOut;
  static const Curve easeInOut = Curves.easeInOut;
  static const Curve elasticOut = Curves.elasticOut;
  static const Curve bounceOut = Curves.bounceOut;
  static const Curve decelerate = Curves.decelerate;
}

/// Border Radius Tokens
class AppRadius {
  static const double small = 8;
  static const double medium = 16;
  static const double large = 24;
  static const double xLarge = 32;
  static const double circular = 100;
}
