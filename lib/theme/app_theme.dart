import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // ── Gradient Colors ──────────────────────────────────────────────
  static const Color gradientStart = Color(0xFF667EEA);
  static const Color gradientMiddle = Color(0xFF9B59B6);
  static const Color gradientEnd = Color(0xFFE91E90);

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [gradientStart, gradientMiddle, gradientEnd],
  );

  static const LinearGradient headerGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFF7C4DFF), Color(0xFFE040FB)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0x22FFFFFF), Color(0x08FFFFFF)],
  );

  // ── Surface Colors ──────────────────────────────────────────────
  static const Color surface = Color(0xFF1A1A2E);
  static const Color surfaceLight = Color(0xFF16213E);
  static const Color surfaceCard = Color(0xFF0F3460);
  static const Color accent = Color(0xFFE040FB);
  static const Color accentSecondary = Color(0xFF7C4DFF);

  // ── Text Colors ─────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xB3FFFFFF);
  static const Color textMuted = Color(0x80FFFFFF);

  // ── Event Palette ───────────────────────────────────────────────
  static const List<Color> eventColors = [
    Color(0xFF7C4DFF),
    Color(0xFF448AFF),
    Color(0xFF66BB6A),
    Color(0xFFFF7043),
    Color(0xFFEF5350),
    Color(0xFF26C6DA),
    Color(0xFFFFCA28),
    Color(0xFFAB47BC),
  ];

  // ── Theme Data ──────────────────────────────────────────────────
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: surface,
      colorScheme: ColorScheme.dark(
        primary: accentSecondary,
        secondary: accent,
        surface: surface,
      ),
      textTheme: GoogleFonts.poppinsTextTheme(
        ThemeData.dark().textTheme,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accentSecondary,
        foregroundColor: textPrimary,
        elevation: 8,
        shape: const CircleBorder(),
      ),
    );
  }

  // ── Decorations ─────────────────────────────────────────────────
  static BoxDecoration get glassMorphism => BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.15),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      );

  static BoxDecoration glassCard({Color? borderColor}) => BoxDecoration(
        color: Colors.white.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: borderColor ?? Colors.white.withValues(alpha: 0.1),
          width: 1,
        ),
      );
}
