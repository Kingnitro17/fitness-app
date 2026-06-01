import 'package:flutter/material.dart';

/// Centralized design tokens for the “Future Times” fitness UI.
///
/// Design decision: keep all hard-coded colors/gradients in one place so that
/// screens can read from a single, typed theme extension instead of sprinkling
/// magic values everywhere.
class FtThemeTokens {
  // Shared
  static const Color yellowButton = Color(0xFFF9A826);
  static const Color yellowButtonText = Color(0xFF1A1A2E);

  // Light
  static const Color lightPrimary = Color(0xFF2EC4B6); // Turquoise
  static const Color lightText = Color(0xFF1A1A2E); // Midnight Blue
  static const Color lightCard = Color(0xFFF5F5F5);

  // Dark
  static const Color darkBackground = Color(0xFF222222); // Dusty Coal
  static const Color darkCard = Color(0xFFC2D8C4); // Matcha Mist
  static const Color darkText = Color(0xFFC2D8C4);
  static const Color darkTextOnCard = Color(0xFF222222);

  // Gradients (Aqua Depth)
  static const Color aquaDepthStart = Color(0xFF0F766E);
  static const Color aquaDepthEnd = Color(0xFF22D3EE);

  static const LinearGradient aquaDepth = LinearGradient(
    colors: [aquaDepthStart, aquaDepthEnd],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  static const LinearGradient aquaDepthReverse = LinearGradient(
    colors: [aquaDepthEnd, aquaDepthStart],
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );
}

