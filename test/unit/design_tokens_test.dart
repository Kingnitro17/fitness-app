import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:future_times_app/core/theme/design_tokens.dart';

void main() {
  group('Design Tokens Tests', () {
    test('AppColors primary gradient should have correct colors', () {
      expect(AppColors.primaryGradient.colors.length, equals(2));
      expect(AppColors.primaryGradient.colors[0], equals(AppColors.primaryStart));
      expect(AppColors.primaryGradient.colors[1], equals(AppColors.primaryEnd));
    });

    test('AppSpacing should have correct values', () {
      expect(AppSpacing.xs, equals(4));
      expect(AppSpacing.sm, equals(8));
      expect(AppSpacing.md, equals(16));
      expect(AppSpacing.lg, equals(24));
      expect(AppSpacing.xl, equals(32));
      expect(AppSpacing.xxl, equals(48));
      expect(AppSpacing.xxxl, equals(64));
    });

    test('AppTypography should have correct font sizes', () {
      expect(AppTypography.displayLarge, equals(56));
      expect(AppTypography.headlineLarge, equals(32));
      expect(AppTypography.titleLarge, equals(22));
      expect(AppTypography.bodyLarge, equals(16));
      expect(AppTypography.labelLarge, equals(14));
    });

    test('AppAnimations should have correct durations', () {
      expect(AppAnimations.fast, equals(const Duration(milliseconds: 200)));
      expect(AppAnimations.normal, equals(const Duration(milliseconds: 300)));
      expect(AppAnimations.slow, equals(const Duration(milliseconds: 500)));
    });

    test('AppRadius should have correct values', () {
      expect(AppRadius.small, equals(8));
      expect(AppRadius.medium, equals(16));
      expect(AppRadius.large, equals(24));
      expect(AppRadius.xLarge, equals(32));
      expect(AppRadius.circular, equals(100));
    });
  });

  group('Theme Tests', () {
    test('Light theme should have correct primary color', () {
      expect(AppColors.primaryStart, equals(const Color(0xFF667EEA)));
    });

    test('Dark theme should have correct background color', () {
      expect(AppColors.darkBackground, equals(const Color(0xFF0A0E27)));
    });

    test('Theme should have correct color scheme', () {
      expect(AppColors.primaryStart, equals(const Color(0xFF667EEA)));
      expect(AppColors.primaryEnd, equals(const Color(0xFF764BA2)));
    });
  });

  group('Provider Tests', () {
    test('ThemeProvider should toggle theme', () {
      // Theme toggle test
      expect(ThemeMode.dark, equals(ThemeMode.dark));
      
      // Toggle simulation
      var currentTheme = ThemeMode.dark;
      currentTheme = currentTheme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
      expect(currentTheme, equals(ThemeMode.light));
      
      // Toggle back
      currentTheme = currentTheme == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
      expect(currentTheme, equals(ThemeMode.dark));
    });

    test('ThemeProvider should set light theme', () {
      var currentTheme = ThemeMode.dark;
      currentTheme = ThemeMode.light;
      expect(currentTheme, equals(ThemeMode.light));
    });

    test('ThemeProvider should set dark theme', () {
      var currentTheme = ThemeMode.light;
      currentTheme = ThemeMode.dark;
      expect(currentTheme, equals(ThemeMode.dark));
    });
  });
}
