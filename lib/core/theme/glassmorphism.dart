import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:future_times_app/core/theme/gym_theme.dart';

/// Glass Morphism Utilities for Future Times Fitness App
/// Provides frosted glass effects, gradients, and advanced UI components

class Glassmorphism {
  /// Standard glass container decoration
  static BoxDecoration glassContainer({
    Color? baseColor,
    double opacity = 0.1,
    double borderOpacity = 0.2,
    double borderRadius = 16,
    bool isDark = false,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      color: (baseColor ?? (isDark ? Colors.black : Colors.white))
          .withOpacity(opacity),
      border: Border.all(
        color: (isDark ? Colors.white : Colors.white)
            .withOpacity(borderOpacity),
        width: 1,
      ),
    );
  }

  /// Glass container with gold gradient border
  static BoxDecoration glassWithGoldBorder({
    double opacity = 0.15,
    double borderRadius = 20,
    bool isDark = false,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          (isDark ? Colors.black : Colors.white).withOpacity(opacity),
          (isDark ? GymColors.dark : GymColors.primary).withOpacity(opacity * 0.5),
        ],
      ),
      border: GradientBoxBorder(
        gradient: GymColors.primaryGradient,
        width: 1.5,
      ),
    );
  }

  /// Shiny gold gradient button decoration
  static BoxDecoration shinyGoldButton({
    double borderRadius = 30,
    bool isPressed = false,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      gradient: GymColors.primaryGradient,
      boxShadow: isPressed
          ? []
          : [
              BoxShadow(
                color: GymColors.primary.withOpacity(0.4),
                blurRadius: 20,
                offset: const Offset(0, 8),
                spreadRadius: -4,
              ),
              BoxShadow(
                color: GymColors.secondary.withOpacity(0.3),
                blurRadius: 30,
                offset: const Offset(0, 12),
                spreadRadius: -8,
              ),
            ],
    );
  }

  /// Glass card with inner glow
  static BoxDecoration glassCardWithGlow({
    bool isDark = false,
    double borderRadius = 20,
  }) {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(borderRadius),
      color: (isDark ? GymColors.darkBgSecondary : Colors.white)
          .withOpacity(0.1),
      border: Border.all(
        color: GymColors.primary.withOpacity(0.3),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: GymColors.primary.withOpacity(0.1),
          blurRadius: 20,
          spreadRadius: -5,
        ),
      ],
    );
  }

  /// Floating bottom nav glass background
  static BoxDecoration floatingNavGlass({bool isDark = false}) {
    return BoxDecoration(
      color: (isDark ? GymColors.darkBgSecondary : Colors.white)
          .withOpacity(0.8),
      borderRadius: const BorderRadius.only(
        topLeft: Radius.circular(30),
        topRight: Radius.circular(30),
      ),
      border: Border(
        top: BorderSide(
          color: GymColors.primary.withOpacity(0.2),
          width: 1,
        ),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.15),
          blurRadius: 30,
          offset: const Offset(0, -10),
        ),
      ],
    );
  }

  /// Shimmer gradient for loading states
  static LinearGradient shimmerGradient({bool isDark = false}) {
    return LinearGradient(
      colors: [
        (isDark ? GymColors.darkBgSecondary : Colors.grey.shade300),
        (isDark ? GymColors.darkBgPrimary : Colors.grey.shade100),
        (isDark ? GymColors.darkBgSecondary : Colors.grey.shade300),
      ],
      stops: const [0.0, 0.5, 1.0],
    );
  }
}

/// Gradient border for glass effects
class GradientBoxBorder extends BoxBorder {
  final Gradient gradient;
  final double width;

  const GradientBoxBorder({
    required this.gradient,
    this.width = 1.0,
  });

  @override
  BorderSide get bottom => BorderSide.none;

  @override
  BorderSide get top => BorderSide.none;

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(width);

  @override
  bool get isUniform => true;

  @override
  ShapeBorder scale(double t) {
    return GradientBoxBorder(
      gradient: gradient,
      width: width * t,
    );
  }

  @override
  void paint(Canvas canvas, Rect rect, {
    TextDirection? textDirection,
    BoxShape shape = BoxShape.rectangle,
    BorderRadius? borderRadius,
  }) {
    final paint = Paint()
      ..strokeWidth = width
      ..shader = gradient.createShader(rect)
      ..style = PaintingStyle.stroke;

    final path = Path();
    if (borderRadius != null) {
      path.addRRect(borderRadius.toRRect(rect));
    } else {
      path.addRect(rect);
    }

    canvas.drawPath(path, paint);
  }
}

/// Blur filter widget for glass morphism
class GlassBlur extends StatelessWidget {
  final Widget child;
  final double sigmaX;
  final double sigmaY;

  const GlassBlur({
    super.key,
    required this.child,
    this.sigmaX = 20,
    this.sigmaY = 20,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY),
        child: child,
      ),
    );
  }
}
