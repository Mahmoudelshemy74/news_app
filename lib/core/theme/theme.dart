import 'package:flutter/material.dart';
import 'package:news_app/core/theme/app_colors.dart';

class AppTheme {
  AppColors colors;
  AppTheme({required this.colors});
  ThemeData get theme => ThemeData(
    colorScheme: ColorScheme(
      brightness: colors.brightness, 
      primary: colors.primary,
      onPrimary: colors.onPrimary,
      secondary: colors.secondary,
      onSecondary: colors.onSecondary,
      error: colors.error,
      onError: colors.onError,
      surface: colors.surface,
      onSurface: colors.onSurface,
    ),
    textTheme: TextTheme(
      bodyLarge: TextStyle(fontSize: 16, color: colors.onPrimary),
      bodyMedium: TextStyle(fontSize: 14, color: colors.onPrimary),
      bodySmall: TextStyle(fontSize: 12, color: colors.onPrimary),
      labelLarge: TextStyle(
        fontSize: 16,
        color: colors.onPrimary,
        fontWeight: FontWeight.w600,
      ),
      labelMedium: TextStyle(
        fontSize: 14,
        color: colors.onPrimary,
        fontWeight: FontWeight.w400,
      ),
      labelSmall: TextStyle(
        fontSize: 12,
        color: colors.onPrimary,
        fontWeight: FontWeight.w200,
      ),
    ),
  );
}