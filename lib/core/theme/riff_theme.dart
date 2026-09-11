import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class RiffTheme {
  RiffTheme._();

  // ── Colors ──────────────────────────────────────────────────────────────
  static const Color black = Color(0xFF000000);
  static const Color background = Color(0xFF0A0A0E);
  static const Color surface = Color(0xFF14141B);
  static const Color surfaceElevated = Color(0xFF1F1F2A);
  static const Color surfaceBorder = Color(0xFF2E2E3E);

  // ── Electric Brand Accents ───────────────────────────────────────────────
  static const Color neonYellow = Color(0xFFFFE600); // Signature Riff Yellow
  static const Color cyberCyan = Color(0xFF00E5FF);
  static const Color neonMint = Color(0xFF00F090);
  static const Color electricPink = Color(0xFFFF2A6D);
  static const Color electricPurple = Color(0xFF9D4EDD);
  static const Color flameOrange = Color(0xFFFF5A1F);

  // ── Text Colors ─────────────────────────────────────────────────────────
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0B0C4);
  static const Color textMuted = Color(0xFF6E6E85);

  // ── Gradients for Text Takes ─────────────────────────────────────────────
  static const List<LinearGradient> textTakeGradients = [
    LinearGradient(
      colors: [Color(0xFF181824), Color(0xFF0A0A0E)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF3A0066), Color(0xFF0D001A)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF004D40), Color(0xFF001F1A)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF5C001E), Color(0xFF1A0008)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
    LinearGradient(
      colors: [Color(0xFF4A3800), Color(0xFF1A1400)],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
    ),
  ];

  // ── Theme Data ──────────────────────────────────────────────────────────
  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      colorScheme: const ColorScheme.dark(
        primary: neonYellow,
        secondary: cyberCyan,
        surface: surface,
        error: electricPink,
      ),
      textTheme: GoogleFonts.plusJakartaSansTextTheme(
        ThemeData.dark().textTheme,
      ).copyWith(
        displayLarge: GoogleFonts.spaceGrotesk(
          fontSize: 32,
          fontWeight: FontWeight.w900,
          color: textPrimary,
          letterSpacing: -0.5,
        ),
        displayMedium: GoogleFonts.spaceGrotesk(
          fontSize: 24,
          fontWeight: FontWeight.w800,
          color: textPrimary,
        ),
        titleLarge: GoogleFonts.spaceGrotesk(
          fontSize: 18,
          fontWeight: FontWeight.w800,
          color: textPrimary,
        ),
        titleMedium: GoogleFonts.spaceGrotesk(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: textPrimary,
        ),
        bodyLarge: GoogleFonts.plusJakartaSans(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: textPrimary,
        ),
        bodyMedium: GoogleFonts.plusJakartaSans(
          fontSize: 13.5,
          fontWeight: FontWeight.w500,
          color: textSecondary,
        ),
      ),
    );
  }
}
