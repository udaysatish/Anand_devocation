import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_theme.dart';
import 'app_colors.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _themeMode == ThemeMode.dark;

  ThemeProvider() {
    _loadTheme();
  }

  void _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    final isDark = prefs.getBool('isDarkMode') ?? false;
    _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode =
        _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _themeMode == ThemeMode.dark);

    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', mode == ThemeMode.dark);

    notifyListeners();
  }

  // Get the current theme data
  ThemeData get currentTheme =>
      isDarkMode ? AppTheme.darkTheme : AppTheme.lightTheme;

  // Get light theme
  ThemeData getLightTheme() => AppTheme.lightTheme;

  // Get dark theme
  ThemeData getDarkTheme() => AppTheme.darkTheme;

  // Get primary color
  Color get primaryColor => AppColors.primaryColor;

  // Get background color based on current theme
  Color get backgroundColor =>
      isDarkMode ? AppColors.darkBackground : AppColors.lightBackground;

  // Get surface color based on current theme
  Color get surfaceColor =>
      isDarkMode ? AppColors.darkSurface : AppColors.lightSurface;

  // Get on surface color based on current theme
  Color get onSurfaceColor =>
      isDarkMode ? AppColors.darkOnSurface : AppColors.lightOnSurface;

  Color get outlineColor =>
      isDarkMode ? AppColors.darkOutline : AppColors.lightOutline;

  // Get text colors
  Color get textPrimary => onSurfaceColor;
  Color get textSecondary => isDarkMode
      ? AppColors.darkOnSurfaceVariant
      : AppColors.lightOnSurfaceVariant;

  // Get divider color
  Color get dividerColor => outlineColor;

  // Get card shadow color
  Color get cardShadowColor => isDarkMode
      ? Colors.black.withOpacity(0.3)
      : Colors.black.withOpacity(0.1);

  // Get surface tint color (for cards, etc.)
  Color get surfaceTintColor => surfaceColor;

  // Get input field background color
  Color get inputBackgroundColor =>
      isDarkMode ? AppColors.darkSurfaceVariant : AppColors.lightSurfaceVariant;

  // Get shadow color based on theme
  Color get shadowColor => isDarkMode
      ? Colors.black.withOpacity(0.3)
      : Colors.black.withOpacity(0.1);

  // Get icon color
  Color get iconColor => onSurfaceColor;
}
