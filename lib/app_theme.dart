import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static ThemeData light() {
    final cs = ColorScheme.fromSeed(seedColor: Colors.indigo);
    return ThemeData(useMaterial3: true,
        colorScheme: cs,
        textTheme: GoogleFonts.interTextTheme(),
        scaffoldBackgroundColor: cs.surface);
  }

  static ThemeData dark() {
    final cs = ColorScheme.fromSeed(
        seedColor: Colors.deepOrange, brightness: Brightness.dark);
    return ThemeData(useMaterial3: true,
        colorScheme: cs,
        textTheme: GoogleFonts.interTextTheme(ThemeData
            .dark()
            .textTheme),
        scaffoldBackgroundColor: cs.surface);
  }
}