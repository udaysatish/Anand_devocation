import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';
import 'app_textstyles.dart';

class AppTheme {
  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryColor,
      onPrimary: AppColors.onPrimary,
      primaryContainer: AppColors.primaryContainer,
      onPrimaryContainer: AppColors.onPrimaryContainer,
      secondary: AppColors.secondaryColor,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: AppColors.secondaryContainer,
      onSecondaryContainer: AppColors.onSecondaryContainer,
      surface: AppColors.lightSurface,
      onSurface: AppColors.lightOnSurface,
      surfaceVariant: AppColors.lightSurfaceVariant,
      onSurfaceVariant: AppColors.lightOnSurfaceVariant,
      background: AppColors.lightBackground,
      onBackground: AppColors.lightOnSurface,
      error: AppColors.errorColor,
      onError: AppColors.onPrimary,
      errorContainer: AppColors.errorContainer,
      outline: AppColors.lightOutline,
      outlineVariant: AppColors.lightOutlineVariant,
    ),

    // Scaffold
    scaffoldBackgroundColor: AppColors.lightBackground,

    // App Bar
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.lightSurface,
      foregroundColor: AppColors.lightOnSurface,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withOpacity(0.1),
      titleTextStyle: GoogleFonts.poppins(
        fontSize: TextStyles.fontSizeTitleLarge,
        fontWeight: FontWeight.w600,
        color: AppColors.lightOnSurface,
      ),
    ),

    // Bottom App Bar
    bottomAppBarTheme: BottomAppBarTheme(
      color: AppColors.lightSurface,
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.1),
      surfaceTintColor: AppColors.lightSurface,
    ),

    // Cards
    cardTheme: CardTheme(
      color: AppColors.lightSurface,
      elevation: 1,
      shadowColor: Colors.black.withOpacity(0.1),
      surfaceTintColor: AppColors.lightSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.lightOutline.withOpacity(0.5)),
      ),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.onPrimary,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelLarge,
          fontWeight: FontWeight.w600,
          height: 1.0,
        ),
      ),
    ),

    // Text Buttons
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        textStyle: GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelLarge,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Outlined Buttons
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        side: BorderSide(color: AppColors.primaryColor),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelLarge,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),

    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.lightSurfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.lightOutline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.lightOutline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: GoogleFonts.poppins(
        color: AppColors.lightOnSurfaceVariant,
        fontSize: TextStyles.fontSizeBodyMedium,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: GoogleFonts.poppins(
        color: AppColors.lightOnSurfaceVariant,
        fontSize: TextStyles.fontSizeBodyMedium,
        fontWeight: FontWeight.w400,
      ),
      floatingLabelStyle: GoogleFonts.poppins(
        color: AppColors.primaryColor,
        fontSize: TextStyles.fontSizeLabelSmall,
        fontWeight: FontWeight.w500,
      ),
    ),

    // Dialog
    dialogTheme: DialogTheme(
      backgroundColor: AppColors.lightSurface,
      surfaceTintColor: AppColors.lightSurface,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    // Bottom Sheet
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.lightSurface,
      surfaceTintColor: AppColors.lightSurface,
      elevation: 4,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
    ),

    // Navigation Bar
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.lightSurface,
      elevation: 1,
      surfaceTintColor: AppColors.lightSurface,
      indicatorColor: AppColors.primaryContainer,
      labelTextStyle: MaterialStateProperty.all(
        GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelSmall,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // Divider
    dividerTheme: DividerThemeData(
      color: AppColors.lightOutlineVariant,
      thickness: 1,
      space: 1,
    ),
  ).copyWith(
    textTheme: TextStyles.buildTextTheme(const ColorScheme.light()),
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.primaryColor,
      onPrimary: AppColors.onPrimary,
      primaryContainer: Color(0xFF1E40AF),
      onPrimaryContainer: Color(0xFFDBEAFE),
      secondary: AppColors.secondaryColor,
      onSecondary: AppColors.onSecondary,
      secondaryContainer: Color(0xFF475569),
      onSecondaryContainer: Color(0xFFE2E8F0),
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkOnSurface,
      surfaceVariant: AppColors.darkSurfaceVariant,
      onSurfaceVariant: AppColors.darkOnSurfaceVariant,
      background: AppColors.darkBackground,
      onBackground: AppColors.darkOnSurface,
      error: AppColors.errorColor,
      onError: AppColors.onPrimary,
      errorContainer: Color(0xFF7F1D1D),
      outline: AppColors.darkOutline,
      outlineVariant: AppColors.darkOutlineVariant,
    ),

    // Scaffold
    scaffoldBackgroundColor: AppColors.darkBackground,

    // App Bar
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.darkSurface,
      foregroundColor: AppColors.darkOnSurface,
      elevation: 0,
      centerTitle: true,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.black.withOpacity(0.3),
      titleTextStyle: GoogleFonts.poppins(
        fontSize: TextStyles.fontSizeTitleLarge,
        fontWeight: FontWeight.w600,
        color: AppColors.darkOnSurface,
      ),
    ),

    // Bottom App Bar
    bottomAppBarTheme: BottomAppBarTheme(
      color: AppColors.darkSurface,
      elevation: 4,
      shadowColor: Colors.black.withOpacity(0.3),
      surfaceTintColor: AppColors.darkSurface,
    ),

    // Cards
    cardTheme: CardTheme(
      color: AppColors.darkSurface,
      elevation: 2,
      shadowColor: Colors.black.withOpacity(0.3),
      surfaceTintColor: AppColors.darkSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.darkOutline.withOpacity(0.5)),
      ),
    ),

    // Buttons
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.onPrimary,
        elevation: 0,
        shadowColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        textStyle: GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelLarge,
          fontWeight: FontWeight.w600,
          height: 1.0,
        ),
      ),
    ),

    // Text Buttons
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        textStyle: GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelLarge,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // Outlined Buttons
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.primaryColor,
        side: BorderSide(color: AppColors.primaryColor),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelLarge,
          fontWeight: FontWeight.w600,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),

    // Input Decoration
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: AppColors.darkSurfaceVariant,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.darkOutline),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.darkOutline),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.errorColor),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: AppColors.errorColor, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      hintStyle: GoogleFonts.poppins(
        color: AppColors.darkOnSurfaceVariant,
        fontSize: TextStyles.fontSizeBodyMedium,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: GoogleFonts.poppins(
        color: AppColors.darkOnSurfaceVariant,
        fontSize: TextStyles.fontSizeBodyMedium,
        fontWeight: FontWeight.w400,
      ),
      floatingLabelStyle: GoogleFonts.poppins(
        color: AppColors.primaryColor,
        fontSize: TextStyles.fontSizeLabelSmall,
        fontWeight: FontWeight.w500,
      ),
    ),

    // Dialog
    dialogTheme: DialogTheme(
      backgroundColor: AppColors.darkSurface,
      surfaceTintColor: AppColors.darkSurface,
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),

    // Bottom Sheet
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: AppColors.darkSurface,
      surfaceTintColor: AppColors.darkSurface,
      elevation: 4,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
    ),

    // Navigation Bar
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AppColors.darkSurface,
      elevation: 1,
      surfaceTintColor: AppColors.darkSurface,
      indicatorColor: const Color(0xFF1E40AF),
      labelTextStyle: MaterialStateProperty.all(
        GoogleFonts.poppins(
          fontSize: TextStyles.fontSizeLabelSmall,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),

    // Divider
    dividerTheme: DividerThemeData(
      color: AppColors.darkOutlineVariant,
      thickness: 1,
      space: 1,
    ),
  ).copyWith(
    textTheme: TextStyles.buildTextTheme(const ColorScheme.dark()),
  );

  // Convenience methods for getting theme properties
  static ColorScheme colorScheme(BuildContext context) =>
      Theme.of(context).colorScheme;
      
  static TextTheme textTheme(BuildContext context) =>
      Theme.of(context).textTheme;
      
  static Color primaryColor(BuildContext context) =>
      Theme.of(context).colorScheme.primary;
      
  static Color backgroundColor(BuildContext context) =>
      Theme.of(context).colorScheme.background;
      
  static Color surfaceColor(BuildContext context) =>
      Theme.of(context).colorScheme.surface;
      
  static Color onSurfaceColor(BuildContext context) =>
      Theme.of(context).colorScheme.onSurface;
}