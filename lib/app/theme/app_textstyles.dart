import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TextStyles {
  // Typography Scale
  static const double fontSizeDisplayLarge = 57.0;
  static const double fontSizeDisplayMedium = 45.0;
  static const double fontSizeDisplaySmall = 36.0;
  static const double fontSizeHeadlineLarge = 32.0;
  static const double fontSizeHeadlineMedium = 28.0;
  static const double fontSizeHeadlineSmall = 24.0;
  static const double fontSizeTitleLarge = 22.0;
  static const double fontSizeTitleMedium = 16.0;
  static const double fontSizeTitleSmall = 14.0;
  static const double fontSizeBodyLarge = 16.0;
  static const double fontSizeBodyMedium = 14.0;
  static const double fontSizeBodySmall = 12.0;
  static const double fontSizeLabelLarge = 14.0;
  static const double fontSizeLabelMedium = 12.0;
  static const double fontSizeLabelSmall = 11.0;

  static TextTheme buildTextTheme(ColorScheme colorScheme) {
    final bool isDark = colorScheme.brightness == Brightness.dark;

    return GoogleFonts.poppinsTextTheme().copyWith(
      // Display
      displayLarge: GoogleFonts.poppins(
        fontSize: fontSizeDisplayLarge,
        fontWeight: FontWeight.w400,
        height: 1.12,
        color: colorScheme.onSurface,
      ),
      displayMedium: GoogleFonts.poppins(
        fontSize: fontSizeDisplayMedium,
        fontWeight: FontWeight.w400,
        height: 1.15,
        color: colorScheme.onSurface,
      ),
      displaySmall: GoogleFonts.poppins(
        fontSize: fontSizeDisplaySmall,
        fontWeight: FontWeight.w400,
        height: 1.22,
        color: colorScheme.onSurface,
      ),

      // Headline
      headlineLarge: GoogleFonts.poppins(
        fontSize: fontSizeHeadlineLarge,
        fontWeight: FontWeight.w400,
        height: 1.25,
        color: colorScheme.onSurface,
      ),
      headlineMedium: GoogleFonts.poppins(
        fontSize: fontSizeHeadlineMedium,
        fontWeight: FontWeight.w400,
        height: 1.3,
        color: colorScheme.onSurface,
      ),
      headlineSmall: GoogleFonts.poppins(
        fontSize: fontSizeHeadlineSmall,
        fontWeight: FontWeight.w400,
        height: 1.35,
        color: colorScheme.onSurface,
      ),

      // Title
      titleLarge: GoogleFonts.poppins(
        fontSize: fontSizeTitleLarge,
        fontWeight: FontWeight.w500,
        height: 1.27,
        color: colorScheme.onSurface,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: fontSizeTitleMedium,
        fontWeight: FontWeight.w500,
        height: 1.25,
        color: colorScheme.onSurface,
        letterSpacing: 0.1,
      ),
      titleSmall: GoogleFonts.poppins(
        fontSize: fontSizeTitleSmall,
        fontWeight: FontWeight.w500,
        height: 1.3,
        color: colorScheme.onSurfaceVariant,
        letterSpacing: 0.1,
      ),

      // Body
      bodyLarge: GoogleFonts.poppins(
        fontSize: fontSizeBodyLarge,
        fontWeight: FontWeight.w400,
        height: 1.5,
        color: colorScheme.onSurface,
        letterSpacing: 0.5,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: fontSizeBodyMedium,
        fontWeight: FontWeight.w400,
        height: 1.43,
        color: colorScheme.onSurface,
        letterSpacing: 0.25,
      ),
      bodySmall: GoogleFonts.poppins(
        fontSize: fontSizeBodySmall,
        fontWeight: FontWeight.w400,
        height: 1.33,
        color: colorScheme.onSurfaceVariant,
        letterSpacing: 0.4,
      ),

      // Label
      labelLarge: GoogleFonts.poppins(
        fontSize: fontSizeLabelLarge,
        fontWeight: FontWeight.w500,
        height: 1.14,
        color: colorScheme.onSurface,
        letterSpacing: 0.1,
      ),
      labelMedium: GoogleFonts.poppins(
        fontSize: fontSizeLabelMedium,
        fontWeight: FontWeight.w500,
        height: 1.33,
        color: colorScheme.onSurfaceVariant,
        letterSpacing: 0.5,
      ),
      labelSmall: GoogleFonts.poppins(
        fontSize: fontSizeLabelSmall,
        fontWeight: FontWeight.w500,
        height: 1.45,
        color: colorScheme.onSurfaceVariant,
        letterSpacing: 0.5,
      ),
    );
  }
}