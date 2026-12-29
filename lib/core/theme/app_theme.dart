import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';
import 'prism_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => _build(Brightness.light);
  static ThemeData get dark => _build(Brightness.dark);

  static ThemeData _build(Brightness brightness) {
    final isDark = brightness == Brightness.dark;

    final colorScheme = isDark
        ? ColorScheme.dark(
            primary: AppColors.darkPrimary,
            secondary: AppColors.darkSecondary,
            tertiary: AppColors.darkTertiary,
            surface: AppColors.darkSurface,
            onPrimary: AppColors.darkBackground,
            onSurface: AppColors.darkPrimary,
            onSecondary: AppColors.darkPrimary,
          )
        : ColorScheme.light(
            primary: AppColors.primary,
            secondary: AppColors.secondary,
            tertiary: AppColors.tertiary,
            surface: AppColors.white,
            onPrimary: AppColors.white,
            onSurface: AppColors.primary,
            onSecondary: AppColors.white,
          );

    final titleStyle = GoogleFonts.manrope(
      fontSize: 17,
      fontWeight: FontWeight.w700,
      color: isDark ? AppColors.darkPrimary : AppColors.primary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: colorScheme,
      scaffoldBackgroundColor:
          isDark ? AppColors.darkBackground : AppColors.background,
      textTheme: AppTextStyles.buildTextTheme(dark: isDark),
      appBarTheme: AppBarTheme(
        backgroundColor:
            isDark ? AppColors.darkBackground : AppColors.background,
        foregroundColor: isDark ? AppColors.darkPrimary : AppColors.primary,
        surfaceTintColor: Colors.transparent,
        shadowColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        titleTextStyle: titleStyle,
      ),
      dividerColor: isDark ? AppColors.darkTertiary : AppColors.tertiary,
      navigationBarTheme: NavigationBarThemeData(
        indicatorColor: isDark ? AppColors.darkPrimary : AppColors.darkBackground,
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return IconThemeData(
              color: isDark ? AppColors.darkBackground : AppColors.white,
            );
          }
          return IconThemeData(
            color: isDark ? AppColors.darkSecondary : AppColors.secondary,
          );
        }),
      ),
      extensions: [isDark ? PrismColors.dark : PrismColors.light],
    );
  }
}
