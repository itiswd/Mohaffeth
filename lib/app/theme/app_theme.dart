import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Central definitions of the application's light and dark theme.
///
/// These base themes establish common typography and density settings. They
/// are later customised in [MohafethApp] with user‑selected accent colours.
class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'Cairo',
    colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
    textTheme: GoogleFonts.cairoTextTheme(),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'Cairo',
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.teal,
      brightness: Brightness.dark,
    ),
    textTheme: GoogleFonts.cairoTextTheme(
      ThemeData(brightness: Brightness.dark).textTheme,
    ),
    visualDensity: VisualDensity.adaptivePlatformDensity,
  );
}