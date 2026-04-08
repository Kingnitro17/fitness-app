import 'package:flutter/material.dart';
import 'ft_theme_tokens.dart';

@immutable
class FtTheme extends ThemeExtension<FtTheme> {
  final Color background;
  final Color card;
  final Color text;
  final Color textOnCard;
  final Color primary;
  final LinearGradient primaryGradient;
  final LinearGradient primaryGradientReverse;
  final Color yellowButton;
  final Color yellowButtonText;

  const FtTheme({
    required this.background,
    required this.card,
    required this.text,
    required this.textOnCard,
    required this.primary,
    required this.primaryGradient,
    required this.primaryGradientReverse,
    required this.yellowButton,
    required this.yellowButtonText,
  });

  factory FtTheme.light() => const FtTheme(
        background: Colors.white,
        card: FtThemeTokens.lightCard,
        text: FtThemeTokens.lightText,
        textOnCard: FtThemeTokens.lightText,
        primary: FtThemeTokens.lightPrimary,
        primaryGradient: FtThemeTokens.aquaDepth,
        primaryGradientReverse: FtThemeTokens.aquaDepthReverse,
        yellowButton: FtThemeTokens.yellowButton,
        yellowButtonText: FtThemeTokens.yellowButtonText,
      );

  factory FtTheme.dark() => const FtTheme(
        background: FtThemeTokens.darkBackground,
        card: FtThemeTokens.darkCard,
        text: FtThemeTokens.darkText,
        textOnCard: FtThemeTokens.darkTextOnCard,
        primary: FtThemeTokens.darkBackground,
        primaryGradient: FtThemeTokens.aquaDepth,
        primaryGradientReverse: FtThemeTokens.aquaDepthReverse,
        yellowButton: FtThemeTokens.yellowButton,
        yellowButtonText: FtThemeTokens.yellowButtonText,
      );

  @override
  FtTheme copyWith({
    Color? background,
    Color? card,
    Color? text,
    Color? textOnCard,
    Color? primary,
    LinearGradient? primaryGradient,
    LinearGradient? primaryGradientReverse,
    Color? yellowButton,
    Color? yellowButtonText,
  }) {
    return FtTheme(
      background: background ?? this.background,
      card: card ?? this.card,
      text: text ?? this.text,
      textOnCard: textOnCard ?? this.textOnCard,
      primary: primary ?? this.primary,
      primaryGradient: primaryGradient ?? this.primaryGradient,
      primaryGradientReverse: primaryGradientReverse ?? this.primaryGradientReverse,
      yellowButton: yellowButton ?? this.yellowButton,
      yellowButtonText: yellowButtonText ?? this.yellowButtonText,
    );
  }

  @override
  FtTheme lerp(ThemeExtension<FtTheme>? other, double t) {
    if (other is! FtTheme) return this;
    return FtTheme(
      background: Color.lerp(background, other.background, t) ?? background,
      card: Color.lerp(card, other.card, t) ?? card,
      text: Color.lerp(text, other.text, t) ?? text,
      textOnCard: Color.lerp(textOnCard, other.textOnCard, t) ?? textOnCard,
      primary: Color.lerp(primary, other.primary, t) ?? primary,
      // Gradients aren’t trivially lerp-able; keep nearest.
      primaryGradient: t < 0.5 ? primaryGradient : other.primaryGradient,
      primaryGradientReverse: t < 0.5 ? primaryGradientReverse : other.primaryGradientReverse,
      yellowButton: Color.lerp(yellowButton, other.yellowButton, t) ?? yellowButton,
      yellowButtonText: Color.lerp(yellowButtonText, other.yellowButtonText, t) ?? yellowButtonText,
    );
  }
}

extension FtThemeX on BuildContext {
  FtTheme get ftTheme => Theme.of(this).extension<FtTheme>()!;
}

