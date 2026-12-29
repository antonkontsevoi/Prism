import 'package:flutter/material.dart';
import 'app_colors.dart';

@immutable
class PrismColors extends ThemeExtension<PrismColors> {
  const PrismColors({
    required this.primary,
    required this.secondary,
    required this.inputBg,
    required this.tertiary,
    required this.onPrimary,
    required this.controlBg,
  });

  /// Main text / icon foreground.
  final Color primary;

  /// Muted text / secondary icons.
  final Color secondary;

  /// Fill for text inputs and chip backgrounds.
  final Color inputBg;

  /// Dividers and subtle borders; unselected chip background.
  final Color tertiary;

  /// Foreground on a primary-coloured surface (selected chip text, button label, toggle indicator).
  final Color onPrimary;

  /// Background for interactive control containers such as [ViewToggle].
  final Color controlBg;

  static const light = PrismColors(
    primary: AppColors.primary,
    secondary: AppColors.secondary,
    inputBg: AppColors.inputBg,
    tertiary: AppColors.tertiary,
    onPrimary: AppColors.white,
    controlBg: AppColors.inputBg,
  );

  static const dark = PrismColors(
    primary: AppColors.darkPrimary,
    secondary: AppColors.darkSecondary,
    inputBg: AppColors.darkInputBg,
    tertiary: AppColors.darkTertiary,
    onPrimary: AppColors.darkBackground,
    controlBg: AppColors.darkTertiary,
  );

  @override
  PrismColors copyWith({
    Color? primary,
    Color? secondary,
    Color? inputBg,
    Color? tertiary,
    Color? onPrimary,
    Color? controlBg,
  }) =>
      PrismColors(
        primary: primary ?? this.primary,
        secondary: secondary ?? this.secondary,
        inputBg: inputBg ?? this.inputBg,
        tertiary: tertiary ?? this.tertiary,
        onPrimary: onPrimary ?? this.onPrimary,
        controlBg: controlBg ?? this.controlBg,
      );

  @override
  PrismColors lerp(PrismColors? other, double t) {
    if (other is! PrismColors) return this;
    return PrismColors(
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      inputBg: Color.lerp(inputBg, other.inputBg, t)!,
      tertiary: Color.lerp(tertiary, other.tertiary, t)!,
      onPrimary: Color.lerp(onPrimary, other.onPrimary, t)!,
      controlBg: Color.lerp(controlBg, other.controlBg, t)!,
    );
  }
}

extension BuildContextColors on BuildContext {
  PrismColors get colors => Theme.of(this).extension<PrismColors>()!;
}
