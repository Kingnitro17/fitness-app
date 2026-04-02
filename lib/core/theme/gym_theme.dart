import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Future Times Gym - Exact Color System from CSS
class GymColors {
  // Light Theme Colors
  static const Color bgPrimary = Color(0xFFFFFFFF);
  static const Color bgSecondary = Color(0xFFF8F9FA);
  static const Color textPrimary = Color(0xFF2C353C);
  static const Color textSecondary = Color(0xFF513427);
  static const Color borderLight = Color(0xFFCEB5B1);
  static const Color primary = Color(0xFFDABD13);
  static const Color secondary = Color(0xFFFED800);
  static const Color blue = Color(0xFF0F85EA);
  static const Color teal = Color(0xFF337287);
  static const Color red = Color(0xFFE74C3C);
  static const Color green = Color(0xFF27AE60);
  static const Color muted = Color(0xFFA06D57);
  static const Color mustard = Color(0xFFB49923);
  static const Color dark = Color(0xFF2C353C);

  // Dark Theme Colors
  static const Color darkBgPrimary = Color(0xFF000000);
  static const Color darkBgSecondary = Color(0xFF1A1A1A);
  static const Color darkTextPrimary = Color(0xFFFFFFFF);
  static const Color darkTextSecondary = Color(0xFFCEB5B1);
  static const Color darkBorderLight = Color(0xFF2C353C);
  static const Color darkDark = Color(0xFF1A1A1A);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primary, secondary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [dark, darkDark],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

/// Border Radius Constants
class GymRadius {
  static const double radiusSm = 8;
  static const double radiusMd = 16;
  static const double radiusLg = 30;
  static const double radiusFull = 50;
}

/// Shadows
class GymShadows {
  static List<BoxShadow> get defaultShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.1),
      blurRadius: 10,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.08),
      blurRadius: 20,
      offset: const Offset(0, 10),
    ),
  ];

  static List<BoxShadow> get hoverShadow => [
    BoxShadow(
      color: GymColors.primary.withValues(alpha: 0.3),
      blurRadius: 30,
      offset: const Offset(0, 15),
    ),
  ];
}

/// Typography
class GymTypography {
  static TextTheme get textTheme => GoogleFonts.poppinsTextTheme();

  static TextStyle get headlineLarge => GoogleFonts.poppins(
    fontSize: 48,
    fontWeight: FontWeight.bold,
    color: GymColors.textPrimary,
  );

  static TextStyle get headlineMedium => GoogleFonts.poppins(
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: GymColors.textPrimary,
  );

  static TextStyle get headlineSmall => GoogleFonts.poppins(
    fontSize: 24,
    fontWeight: FontWeight.w600,
    color: GymColors.textPrimary,
  );

  static TextStyle get titleLarge => GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: GymColors.textPrimary,
  );

  static TextStyle get bodyLarge => GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.normal,
    color: GymColors.textSecondary,
  );

  static TextStyle get bodyMedium => GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: GymColors.textSecondary,
  );
}

/// Theme Configuration
class GymTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: GymColors.bgPrimary,
      primaryColor: GymColors.primary,
      colorScheme: const ColorScheme.light(
        primary: GymColors.primary,
        secondary: GymColors.secondary,
        surface: GymColors.bgSecondary,
        background: GymColors.bgPrimary,
        onPrimary: GymColors.dark,
        onSecondary: GymColors.dark,
        onSurface: GymColors.textPrimary,
        onBackground: GymColors.textPrimary,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.light().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: GymColors.bgPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: GymColors.textPrimary,
        ),
        iconTheme: const IconThemeData(color: GymColors.textPrimary),
      ),
      cardTheme: CardThemeData(
        color: GymColors.bgPrimary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: GymColors.primary,
          foregroundColor: GymColors.dark,
          minimumSize: const Size(200, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GymRadius.radiusFull),
          ),
          elevation: 0,
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: GymColors.textPrimary,
          side: const BorderSide(color: GymColors.blue, width: 2),
          minimumSize: const Size(200, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GymRadius.radiusFull),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GymColors.bgSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GymRadius.radiusMd),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: GymColors.bgPrimary,
        selectedItemColor: GymColors.primary,
        unselectedItemColor: GymColors.muted,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: GymColors.darkBgPrimary,
      primaryColor: GymColors.primary,
      colorScheme: const ColorScheme.dark(
        primary: GymColors.primary,
        secondary: GymColors.secondary,
        surface: GymColors.darkBgSecondary,
        background: GymColors.darkBgPrimary,
        onPrimary: GymColors.dark,
        onSecondary: GymColors.dark,
        onSurface: GymColors.darkTextPrimary,
        onBackground: GymColors.darkTextPrimary,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: GymColors.darkBgPrimary,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: GymColors.darkTextPrimary,
        ),
        iconTheme: const IconThemeData(color: GymColors.darkTextPrimary),
      ),
      cardTheme: CardThemeData(
        color: GymColors.darkBgSecondary,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(GymRadius.radiusMd),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: GymColors.primary,
          foregroundColor: GymColors.dark,
          minimumSize: const Size(200, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GymRadius.radiusFull),
          ),
          elevation: 0,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: GymColors.darkTextPrimary,
          side: const BorderSide(color: GymColors.blue, width: 2),
          minimumSize: const Size(200, 56),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(GymRadius.radiusFull),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: GymColors.darkBgSecondary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(GymRadius.radiusMd),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: GymColors.darkBgSecondary,
        selectedItemColor: GymColors.primary,
        unselectedItemColor: GymColors.darkTextSecondary,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
