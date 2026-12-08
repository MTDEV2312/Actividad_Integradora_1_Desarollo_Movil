import 'package:material_ui/material_ui.dart';

/// Figma design.
class AppColors {
  AppColors._();

  static const Color valorantRed = Color(0xFFFF4655);
  static const Color darkNavy = Color(0xFF0F1923);
  static const Color surface = Color(0xFF1B2733);
  static const Color raisedSurface = Color(0xFF263545);
  static const Color lightText = Color(0xFFECE8E1);
  static const Color mutedText = Color(0xFFA6B0BA);
}

/// Application theme.
class AppTheme {
  AppTheme._();

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkNavy,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.valorantRed,
      surface: AppColors.surface,
      onPrimary: Colors.white,
      onSurface: AppColors.lightText,
    ),
    fontFamily: 'Inter',
  );
}
