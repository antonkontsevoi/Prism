import 'package:flutter/material.dart';

abstract final class AppColors {
  // Light palette
  static const Color primary = Color(0xFF1A1A1A);
  static const Color secondary = Color(0xFF666666);
  static const Color tertiary = Color(0xFFE5E5E5);
  static const Color background = Color(0xFFF9F9F9);
  static const Color inputBg = Color(0xFFEFEFEF);
  static const Color white = Color(0xFFFFFFFF);
  static const Color invertedButton = Color(0xFF3A3A3A);

  // Dark palette
  static const Color darkBackground = Color(0xFF1A1A1A);
  static const Color darkSurface = Color(0xFF222222);
  static const Color darkInputBg = Color(0xFF2A2A2A);
  static const Color darkPrimary = Color(0xFFF9F9F9);
  static const Color darkSecondary = Color(0xFF999999);
  static const Color darkTertiary = Color(0xFF333333);

  // Semantic / UI
  static const Color photoCardPlaceholder = Color(0xFFE0E0E0);
  static const Color photoCardOverlay = Color(0xCC000000);
  static const Color favoriteAccent = Color(0xFFE53935);
}
