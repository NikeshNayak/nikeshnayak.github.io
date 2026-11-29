import 'package:flutter/material.dart';

import 'app_colors.dart';

const headingFont = 'Poppins';
const bodyFont = 'Work Sans';

ThemeData buildAppTheme() {
  const heading = TextStyle(
    fontFamily: headingFont,
    color: AppColors.textPrimary,
    fontWeight: FontWeight.w700,
    height: 1.2,
  );
  const body = TextStyle(
    fontFamily: bodyFont,
    color: AppColors.textPrimary,
    height: 1.6,
  );
  return ThemeData(
    brightness: Brightness.dark,
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    fontFamily: bodyFont,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.accent,
      onPrimary: AppColors.onAccent,
      secondary: AppColors.highlight,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      outline: AppColors.border,
    ),
    textTheme: TextTheme(
      displayLarge: heading.copyWith(fontSize: 56),
      displayMedium: heading.copyWith(fontSize: 44),
      displaySmall: heading.copyWith(fontSize: 34),
      headlineMedium: heading.copyWith(fontSize: 30),
      headlineSmall: heading.copyWith(fontSize: 24),
      titleLarge: heading.copyWith(fontSize: 20, fontWeight: FontWeight.w600),
      titleMedium: heading.copyWith(fontSize: 17, fontWeight: FontWeight.w600),
      titleSmall: heading.copyWith(fontSize: 15, fontWeight: FontWeight.w600),
      bodyLarge: body.copyWith(fontSize: 18),
      bodyMedium: body.copyWith(fontSize: 16),
      bodySmall: body.copyWith(fontSize: 14, color: AppColors.textMuted),
      labelLarge: body.copyWith(fontSize: 15, fontWeight: FontWeight.w600, height: 1.2),
      labelMedium: body.copyWith(fontSize: 13, fontWeight: FontWeight.w500, height: 1.2),
    ),
    dividerColor: AppColors.border,
    drawerTheme: const DrawerThemeData(backgroundColor: AppColors.surface),
  );
}
