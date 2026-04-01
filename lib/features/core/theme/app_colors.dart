import 'package:flutter/material.dart';

class AppColors {
  // Dark Theme
  static const Color darkBgPrimary = Color(0xFF0D1117);
  static const Color darkBgSecondary = Color(0xFF161B22);
  static const Color darkBgCard = Color(0xFF21262D);
  static const Color darkTextPrimary = Color(0xFFF0F6FC);
  static const Color darkTextSecondary = Color(0xFF8B949E);
  
  // Light Theme
  static const Color lightBgPrimary = Color(0xFFFFFFFF);
  static const Color lightBgSecondary = Color(0xFFF6F8FA);
  static const Color lightTextPrimary = Color(0xFF0D1117);
  static const Color lightTextSecondary = Color(0xFF656D76);
  
  // Core Colors
  static const Color primary = Color(0xFF00D4FF); // Futuristic cyan
  static const Color secondary = Color(0xFF00FF88); // Neon green/teal
  static const Color accent = Color(0xFF7C3AED); // Purple accent
  
  // Status Colors
  static const Color success = Color(0xFF00FF88);
  static const Color error = Color(0xFFFF4D4F);
  static const Color warning = Color(0xFFFFA500);
  static const Color info = Color(0xFF00D4FF);
  
  // Glassmorphism
  static const Color glassBg = Color(0x40FFFFFF); // 25% white
  static const Color glassBorder = Color(0x80FFFFFF); // 50% white border
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );
  
  static const LinearGradient darkGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [darkBgPrimary, darkBgSecondary],
  );
  
  static const LinearGradient shimmerGradient = LinearGradient(
    colors: [Color(0xFF0D1117), Color(0xFF1A1A2E), Color(0xFF16213E), Color(0xFF0D1117)],
    stops: [0.0, 0.35, 0.5, 1.0],
    begin: Alignment(-1.0, -1.0),
    end: Alignment(1.0, 1.0),
  );
}

