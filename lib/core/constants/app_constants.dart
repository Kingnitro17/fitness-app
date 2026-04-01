import 'package:flutter/material.dart';

class AppConstants {
  // Border Radii
  static const double radiusSm = 8.0;
  static const double radiusMd = 16.0;
  static const double radiusLg = 30.0;
  static const double radiusFull = 50.0;

  static final BorderRadius borderRadiusSm = BorderRadius.circular(radiusSm);
  static final BorderRadius borderRadiusMd = BorderRadius.circular(radiusMd);
  static final BorderRadius borderRadiusLg = BorderRadius.circular(radiusLg);
  static final BorderRadius borderRadiusFull = BorderRadius.circular(radiusFull);

  // Spacing
  static const double paddingZero = 0.0;
  static const double paddingSm = 8.0;
  static const double paddingMd = 16.0;
  static const double paddingLg = 24.0;
  static const double paddingXl = 32.0;

  // Animation Durations
  static const Duration durationFast = Duration(milliseconds: 200);
  static const Duration durationMedium = Duration(milliseconds: 400);
  static const Duration durationSlow = Duration(milliseconds: 800);

  // Curves
  static const Curve curveDefault = Cubic(0.4, 0.0, 0.2, 1.0); // cubic-bezier(0.4,0,0.2,1)
}
