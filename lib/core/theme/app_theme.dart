import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../constants/app_colors.dart';

@immutable
class GlassThemeExtension extends ThemeExtension<GlassThemeExtension> {
  final Color glassColor;
  final Color glassBorderColor;
  final double blurSigma;

  const GlassThemeExtension({
    required this.glassColor,
    required this.glassBorderColor,
    required this.blurSigma,
  });

  @override
  GlassThemeExtension copyWith({
    Color? glassColor,
    Color? glassBorderColor,
    double? blurSigma,
  }) {
    return GlassThemeExtension(
      glassColor: glassColor ?? this.glassColor,
      glassBorderColor: glassBorderColor ?? this.glassBorderColor,
      blurSigma: blurSigma ?? this.blurSigma,
    );
  }

  @override
  GlassThemeExtension lerp(ThemeExtension<GlassThemeExtension>? other, double t) {
    if (other is! GlassThemeExtension) {
      return this;
    }
    return GlassThemeExtension(
      glassColor: Color.lerp(glassColor, other.glassColor, t)!,
      glassBorderColor: Color.lerp(glassBorderColor, other.glassBorderColor, t)!,
      blurSigma: blurSigma + (other.blurSigma - blurSigma) * t,
    );
  }
}

class AppTheme {
  static final TextTheme _textTheme = GoogleFonts.outfitTextTheme();

  static final ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    primaryColor: AppColors.pastelBlue,
    colorScheme: const ColorScheme.light(
      primary: AppColors.pastelBlue,
      secondary: AppColors.pastelPink,
      surface: AppColors.lightSurface,
      onSurface: AppColors.black,
    ),
    textTheme: _textTheme.apply(
      bodyColor: AppColors.black,
      displayColor: AppColors.black,
    ),
    extensions: [
      GlassThemeExtension(
        glassColor: AppColors.white.withOpacity(0.2),
        glassBorderColor: AppColors.white.withOpacity(0.3),
        blurSigma: 10.0,
      ),
    ],
  );

  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    primaryColor: AppColors.neonCyan,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.neonCyan,
      secondary: AppColors.neonPurple,
      surface: AppColors.darkSurface,
      onSurface: AppColors.white,
    ),
    textTheme: _textTheme.apply(
      bodyColor: AppColors.white,
      displayColor: AppColors.white,
    ),
    extensions: [
      GlassThemeExtension(
        glassColor: AppColors.darkSurface.withOpacity(0.3),
        glassBorderColor: AppColors.white.withOpacity(0.1),
        blurSigma: 10.0,
      ),
    ],
  );
}
