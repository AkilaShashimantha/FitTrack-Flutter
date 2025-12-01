import 'package:flutter/material.dart';
import 'app_colors.dart';
import '../services/theme_service.dart';

class AppTextStyles {
  static bool get _isDark => ThemeService().isDarkMode;

  static TextStyle get heading => TextStyle(
    color: _isDark ? AppColors.textWhite : AppColors.lightText,
    fontSize: 24,
    fontWeight: FontWeight.bold,
    letterSpacing: 1.2,
  );
  static TextStyle get subHeading => TextStyle(
    color: _isDark ? AppColors.textGrey : AppColors.lightTextGrey,
    fontSize: 16,
    fontWeight: FontWeight.w500,
  );
  static TextStyle get body => TextStyle(
    color: _isDark ? AppColors.textWhite : AppColors.lightText,
    fontSize: 14,
  );
  static TextStyle get value => TextStyle(
    color: AppColors.neonCyan,
    fontSize: 32,
    fontWeight: FontWeight.bold,
    shadows: [
      Shadow(
        blurRadius: 10.0,
        color: AppColors.neonCyan,
        offset: Offset(0, 0),
      ),
    ],
  );
}
