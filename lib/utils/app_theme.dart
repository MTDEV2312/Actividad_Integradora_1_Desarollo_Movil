import 'package:material_ui/material_ui.dart';

/// Tokens centrales de color basados en el diseño de Figma de ValorantDex.
class AppColors {
  AppColors._();

  static const Color valorantRed = Color(0xFFFF4655);
  static const Color darkNavy = Color(0xFF0F1923);
  static const Color surface = Color(0xFF1B2733);
  static const Color raisedSurface = Color(0xFF263545);
  static const Color lightText = Color(0xFFECE8E1);
  static const Color mutedText = Color(0xFFA6B0BA);
  static const Color tealAccent = Color(0xFF35C99A);

  static const Color lightBackground = Color(0xFFF4F1EA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightRaisedSurface = Color(0xFFE6E1D6);
  static const Color darkText = Color(0xFF0F1923);
  static const Color lightMutedText = Color(0xFF53606E);
}

/// Definiciones de tema global para ValorantDex.
class AppTheme {
  AppTheme._();

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkNavy,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.valorantRed,
      surface: AppColors.surface,
      surfaceContainerHigh: AppColors.raisedSurface,
      onPrimary: Colors.white,
      onSurface: AppColors.lightText,
      onSurfaceVariant: AppColors.mutedText,
    ),
    fontFamily: 'Inter',
  );

  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    colorScheme: const ColorScheme.light(
      primary: AppColors.valorantRed,
      surface: AppColors.lightSurface,
      surfaceContainerHigh: AppColors.lightRaisedSurface,
      onPrimary: Colors.white,
      onSurface: AppColors.darkText,
      onSurfaceVariant: AppColors.lightMutedText,
    ),
    fontFamily: 'Inter',
  );
}
