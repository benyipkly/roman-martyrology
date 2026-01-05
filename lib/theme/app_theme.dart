import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color rubricRed = Color(0xFF8B0000); // Dark Red
  static const Color paperBackground = Color(0xFFF8F5E6); // Parchment-like
  static const Color textBlack = Color(0xFF2C2C2C); // Softer black

  static const Color darkBackground = Color(0xFF1C1C1E);
  static const Color textWhite = Color(0xFFE5E5E7);

  static ThemeData lightTheme() {
    return ThemeData(
      brightness: Brightness.light,
      primaryColor: rubricRed,
      scaffoldBackgroundColor: paperBackground,
      colorScheme: ColorScheme.light(
        primary: rubricRed,
        surface: paperBackground,
        onSurface: textBlack,
        secondary: rubricRed,
      ),
      textTheme: GoogleFonts.ebGaramondTextTheme().copyWith(
        displayLarge: GoogleFonts.ebGaramond(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: rubricRed,
        ),
        headlineMedium: GoogleFonts.ebGaramond(
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: rubricRed,
        ),
        bodyLarge: GoogleFonts.ebGaramond(
          fontSize: 18,
          color: textBlack,
          height: 1.5,
        ),
        bodyMedium: GoogleFonts.ebGaramond(
          fontSize: 16,
          color: textBlack,
          height: 1.5,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: paperBackground,
        elevation: 0,
        iconTheme: IconThemeData(color: rubricRed),
        titleTextStyle: GoogleFonts.ebGaramond(
          color: rubricRed,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  static ThemeData darkTheme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: rubricRed,
      scaffoldBackgroundColor: darkBackground,
      colorScheme: ColorScheme.dark(
        primary: rubricRed,
        surface: darkBackground,
        onSurface: textWhite,
        secondary: rubricRed,
      ),
      textTheme: GoogleFonts.ebGaramondTextTheme(ThemeData.dark().textTheme)
          .copyWith(
            displayLarge: GoogleFonts.ebGaramond(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: rubricRed,
            ),
            headlineMedium: GoogleFonts.ebGaramond(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: rubricRed,
            ),
            bodyLarge: GoogleFonts.ebGaramond(
              fontSize: 18,
              color: textWhite,
              height: 1.5,
            ),
            bodyMedium: GoogleFonts.ebGaramond(
              fontSize: 16,
              color: textWhite,
              height: 1.5,
            ),
          ),
      appBarTheme: AppBarTheme(
        backgroundColor: darkBackground,
        elevation: 0,
        iconTheme: IconThemeData(color: rubricRed),
        titleTextStyle: GoogleFonts.ebGaramond(
          color: rubricRed,
          fontSize: 22,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
