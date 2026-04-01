import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

class GlassContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry margin;
  final BorderRadius? borderRadius;
  final double blurSigma;
  final Color? backgroundColor;
  final Color? borderColor;
  final bool isFeatured;
  final bool isAdvanced;

  const GlassContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding = const EdgeInsets.all(AppConstants.paddingLg),
    this.margin = EdgeInsets.zero,
    this.borderRadius,
    this.blurSigma = 20.0,
    this.backgroundColor,
    this.borderColor,
    this.isFeatured = false,
    this.isAdvanced = false,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final effectiveRadius = borderRadius ?? AppConstants.borderRadiusLg;

    final bgInfoColor = backgroundColor ??
        (isAdvanced
            ? (isDark ? Colors.black26 : Colors.white24)
            : AppColors.glassBackground(isDark));
            
    final borderInfoColor = borderColor ??
        (isFeatured
            ? AppColors.blueAccent
            : AppColors.glassBorder(isDark));

    return Container(
      width: width,
      height: height,
      margin: margin,
      decoration: BoxDecoration(
        borderRadius: effectiveRadius,
        boxShadow: [
          if (isAdvanced)
            BoxShadow(
              color: AppColors.blueAccent.withValues(alpha: 0.15),
              blurRadius: 35,
              offset: const Offset(0, 16),
            )
          else
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.05),
              blurRadius: 30,
              offset: const Offset(0, 10),
            ),
        ],
      ),
      child: ClipRRect(
        borderRadius: effectiveRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              color: bgInfoColor,
              borderRadius: effectiveRadius,
              border: Border.all(color: borderInfoColor, width: isFeatured ? 2.0 : 1.0),
              gradient: isAdvanced
                  ? RadialGradient(
                      center: Alignment.topRight,
                      radius: 1.5,
                      colors: [
                        AppColors.blueAccent.withValues(alpha: 0.2),
                        bgInfoColor,
                        AppColors.primary.withValues(alpha: 0.1),
                      ],
                    )
                  : null,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
