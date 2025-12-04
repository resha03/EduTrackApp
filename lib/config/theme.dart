import 'package:flutter/material.dart';

class AppTheme {
  // Enchanted Garden Party Colors
  static const Color enchantedPurple = Color(0xFF8B5CF6);
  static const Color mysticPink = Color(0xFFEC4899);
  static const Color gardenGreen = Color(0xFF10B981);
  static const Color sunshineYellow = Color(0xFFFBBF24);
  static const Color skyBlue = Color(0xFF3B82F6);
  static const Color petalWhite = Color(0xFFFFFBFE);

  static ColorScheme colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: enchantedPurple,
    onPrimary: petalWhite,
    secondary: mysticPink,
    onSecondary: petalWhite,
    tertiary: gardenGreen,
    error: Colors.red.shade400,
    onError: petalWhite,
    surface: petalWhite,
    onSurface: Colors.grey.shade900,
  );

  static BoxDecoration gradientBackground = BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        enchantedPurple.withOpacity(0.1),
        mysticPink.withOpacity(0.1),
        skyBlue.withOpacity(0.1),
      ],
    ),
  );

  static BoxDecoration cardDecoration = BoxDecoration(
    color: petalWhite,
    borderRadius: BorderRadius.circular(20),
    boxShadow: [
      BoxShadow(
        color: enchantedPurple.withOpacity(0.1),
        blurRadius: 20,
        offset: const Offset(0, 10),
        spreadRadius: 0,
      ),
    ],
  );

  static LinearGradient primaryGradient = const LinearGradient(
    colors: [enchantedPurple, mysticPink],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static LinearGradient successGradient = LinearGradient(
    colors: [gardenGreen, gardenGreen.withOpacity(0.7)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static ThemeData? lightTheme;
}