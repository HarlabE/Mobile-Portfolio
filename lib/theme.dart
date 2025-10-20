import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

final ColorScheme lightColorScheme = ColorScheme.light().copyWith(
  primary: Colors.teal,
  onPrimary: Colors.white,
  secondary: Colors.amber,
  onSecondary: Colors.black,
);

final ThemeData lightMode = ThemeData(
  brightness: Brightness.light,
  colorScheme: lightColorScheme,
  appBarTheme: AppBarTheme(
    backgroundColor: lightColorScheme.primary,
    foregroundColor: lightColorScheme.onPrimary,
    titleTextStyle: GoogleFonts.agbalumo(fontSize: 20),
  ),
  iconTheme: IconThemeData(size: 30, color: lightColorScheme.onPrimary),
);

final ColorScheme darkColorScheme = ColorScheme.dark().copyWith(
  primary: Colors.teal,
  onPrimary: Colors.white,
  secondary: Colors.amber.shade700,
  onSecondary: Colors.black,
  onSurface: Colors.grey.shade500,
);

final ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: darkColorScheme,
  appBarTheme: AppBarTheme(
    backgroundColor: darkColorScheme.primary,
    foregroundColor: Colors.grey.shade300,
    titleTextStyle: GoogleFonts.agbalumo(fontSize: 20),
    iconTheme: IconThemeData(size: 30, color: darkColorScheme.onPrimary),
  ),
);
