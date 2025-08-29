import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Paleta femenina, suave
  static const Color rose = Color(0xFFFF5C8A);
  static const Color blush = Color(0xFFFFA6C9);
  static const Color petal = Color(0xFFFFE3EC);
  static const Color cream = Color(0xFFFFF7F9);
  static const Color plum = Color(0xFF58355E);

  static ThemeData theme() {
    final base = ThemeData(useMaterial3: true);
    final scheme = ColorScheme.fromSeed(
      seedColor: rose,
      primary: rose,
      secondary: blush,
      surface: cream,
      background: cream,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: plum,
      onBackground: plum,
      brightness: Brightness.light,
    );
    return base.copyWith(
      colorScheme: scheme,
      scaffoldBackgroundColor: cream,
      textTheme: GoogleFonts.poppinsTextTheme(base.textTheme).apply(
        bodyColor: scheme.onBackground,
        displayColor: scheme.onBackground,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.poppins(
          fontWeight: FontWeight.w700, fontSize: 20, color: scheme.onBackground),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          backgroundColor: rose,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
        ),
      ),
      chipTheme: base.chipTheme.copyWith(
        selectedColor: rose.withOpacity(.12),
        backgroundColor: Colors.white,
        labelStyle: TextStyle(color: scheme.onBackground),
        side: BorderSide(color: rose.withOpacity(.25)),
        shape: StadiumBorder(),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
    cardTheme: CardThemeData(
    elevation: 0,
    color: Colors.white.withOpacity(.75),
    shadowColor: rose.withOpacity(.15),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
  ),

    );
  }
}
