import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract final class AppTheme {
  static const _primaryColor = Color(0xFF7C5CFC);
  static const _surfaceColor = Color(0xFF1A1A2E);
  static const _cardColor = Color(0xFF16213E);
  static const _onSurface = Color(0xFFF0F0F5);
  static const _onSurfaceMuted = Color(0xFF8A8A9A);

  static ThemeData get dark => ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: _surfaceColor,
        colorScheme: const ColorScheme.dark(
          primary: _primaryColor,
          surface: _surfaceColor,
          onSurface: _onSurface,
        ),
        textTheme: GoogleFonts.interTextTheme(
          ThemeData.dark().textTheme,
        ).apply(bodyColor: _onSurface, displayColor: _onSurface),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: _primaryColor,
            foregroundColor: Colors.white,
            minimumSize: const Size(double.infinity, 56),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: GoogleFonts.inter(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        cardColor: _cardColor,
        extensions: const [AppColors()],
      );
}

class AppColors extends ThemeExtension<AppColors> {
  const AppColors();

  final Color primary = const Color(0xFF7C5CFC);
  final Color surface = const Color(0xFF1A1A2E);
  final Color card = const Color(0xFF16213E);
  final Color onSurface = const Color(0xFFF0F0F5);
  final Color muted = const Color(0xFF8A8A9A);
  final Color accent = const Color(0xFFE040FB);
  final Color success = const Color(0xFF4CAF50);

  @override
  AppColors copyWith() => const AppColors();

  @override
  AppColors lerp(AppColors? other, double t) => this;

  static AppColors of(BuildContext context) =>
      Theme.of(context).extension<AppColors>()!;
}
