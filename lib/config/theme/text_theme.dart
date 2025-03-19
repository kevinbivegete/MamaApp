import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class TTextThem {
  static TextTheme lightTextTheme = TextTheme(
    // Body Text
    bodyLarge: GoogleFonts.poppins().copyWith(
      fontSize: 16,
      fontWeight: FontWeight.normal,
      letterSpacing: 0.15,
    ),
    bodyMedium: GoogleFonts.poppins().copyWith(
        fontSize: 14, fontWeight: FontWeight.normal, letterSpacing: 0.25),
    bodySmall: GoogleFonts.poppins().copyWith(
        fontSize: 12, fontWeight: FontWeight.normal, letterSpacing: 0.4),

    // Heading Text
    headlineLarge: GoogleFonts.poppins().copyWith(
      fontSize: 32,
      fontWeight: FontWeight.normal,
    ),
    headlineMedium: GoogleFonts.poppins().copyWith(
      fontSize: 28,
      fontWeight: FontWeight.normal,
    ),
    headlineSmall: GoogleFonts.poppins().copyWith(
      fontSize: 24,
      fontWeight: FontWeight.normal,
    ),

    // Title Text
    titleLarge: GoogleFonts.poppins().copyWith(
      fontSize: 22,
      fontWeight: FontWeight.w500,
    ),
    titleMedium: GoogleFonts.poppins().copyWith(
      fontSize: 16,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.15,
    ),
    titleSmall: GoogleFonts.poppins().copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
    ),

    //   Label Text
    labelLarge: GoogleFonts.poppins().copyWith(
      fontSize: 14,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.1,
    ),
    labelMedium: GoogleFonts.poppins().copyWith(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    ),
    labelSmall: GoogleFonts.poppins().copyWith(
      fontSize: 11,
      fontWeight: FontWeight.w500,
      letterSpacing: 0.5,
    ),

    //   Display Text
    displayLarge: GoogleFonts.poppins().copyWith(
      fontSize: 57,
      fontWeight: FontWeight.normal,
      letterSpacing: 0,
    ),
    displayMedium: GoogleFonts.poppins().copyWith(
      fontSize: 45,
      fontWeight: FontWeight.normal,
      letterSpacing: 0,
    ),
    displaySmall: GoogleFonts.poppins().copyWith(
      fontSize: 36,
      fontWeight: FontWeight.normal,
      letterSpacing: 0,
    ),
  );
}
