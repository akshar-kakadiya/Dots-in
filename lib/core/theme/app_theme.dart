import 'package:flutter/material.dart';
import 'package:google_fonts/Google_fonts.dart';

class AppTheme {
  static const Color darkBackground = Color(0xFF090A0F);
  static const Color cyanGlow = Color(0xFF00F0FF);
  static const Color purpleGlow = Color(0xFF7000FF);
  static const Color blueGlow = Color(0xFF0066FF);
  static const Color cardColor = Colors.white;
  static const Color cardDarkColor = Color(0xFF161821);
  static const Color textPrimary = Color(0xFFE2E2E2);
  static const Color textSecondary = Color(0xFF8C8D94);
  static const Color orangeBadge = Color(0xFFFF6B00);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: const ColorScheme.dark(
        primary: cyanGlow,
        secondary: purpleGlow,
        background: darkBackground,
        surface: cardDarkColor,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(
        ThemeData.dark().textTheme.copyWith(
          displayLarge: const TextStyle(color: textPrimary, fontWeight: FontWeight.bold),
          bodyLarge: const TextStyle(color: textPrimary),
          bodyMedium: const TextStyle(color: textSecondary),
        ),
      ),
    );
  }

  static BoxDecoration get cinematicBackground {
    return const BoxDecoration(
      color: darkBackground,
      gradient: RadialGradient(
        center: Alignment(-0.5, -0.8),
        radius: 1.5,
        colors: [
          Color(0xFF111E36),
          Color(0xFF090A0F),
          Color(0xFF050508),
        ],
        stops: [0.0, 0.6, 1.0],
      ),
    );
  }
}
