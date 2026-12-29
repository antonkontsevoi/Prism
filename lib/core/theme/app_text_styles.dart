import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle get headline => GoogleFonts.manrope(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: AppColors.primary,
      );

  static TextStyle get body => GoogleFonts.manrope(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: AppColors.primary,
      );

  static TextStyle get label => GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: AppColors.secondary,
      );

  // Photo card overlay text — always rendered on a dark gradient, always white
  static TextStyle get photoCardTitle => GoogleFonts.manrope(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: AppColors.white,
      );

  static TextStyle get photoCardSubtitle => GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.white,
      );

  // Component base styles — no color set; callers use .copyWith(color: …)
  static TextStyle get caption => GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w400,
      );

  static TextStyle get tagLabel => GoogleFonts.manrope(
        fontSize: 14,
        fontWeight: FontWeight.w500,
      );

  static TextStyle get parameterValue => GoogleFonts.manrope(
        fontSize: 17,
        fontWeight: FontWeight.w600,
      );

  static TextStyle get button => GoogleFonts.manrope(
        fontSize: 15,
        fontWeight: FontWeight.w600,
      );

  static TextTheme buildTextTheme({bool dark = false}) {
    final primaryColor = dark ? AppColors.darkPrimary : AppColors.primary;
    final secondaryColor = dark ? AppColors.darkSecondary : AppColors.secondary;
    return GoogleFonts.manropeTextTheme().copyWith(
      headlineMedium: GoogleFonts.manrope(
        fontSize: 22,
        fontWeight: FontWeight.w600,
        color: primaryColor,
      ),
      bodyMedium: GoogleFonts.manrope(
        fontSize: 15,
        fontWeight: FontWeight.w400,
        color: primaryColor,
      ),
      labelMedium: GoogleFonts.manrope(
        fontSize: 13,
        fontWeight: FontWeight.w500,
        color: secondaryColor,
      ),
    );
  }
}
