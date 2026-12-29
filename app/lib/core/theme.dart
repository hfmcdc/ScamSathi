import 'package:flutter/material.dart';

const navy = Color(0xFF0B1F3A);
const paleBlue = Color(0xFFDCE8FA);

ThemeData buildTheme() {
  final colors = ColorScheme.fromSeed(seedColor: navy).copyWith(
    primary: navy,
    onPrimary: Colors.white,
    surface: Colors.white,
    onSurface: navy,
  );

  return ThemeData(
    colorScheme: colors,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor: navy,
      foregroundColor: Colors.white,
    ),
    navigationBarTheme: const NavigationBarThemeData(
      indicatorColor: paleBlue,
      height: 76,
    ),
    // Larger text for people who find small print hard to read.
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
      titleLarge: TextStyle(fontSize: 21, fontWeight: FontWeight.w600),
      bodyLarge: TextStyle(fontSize: 18, height: 1.4),
      bodyMedium: TextStyle(fontSize: 16, height: 1.4),
    ),
  );
}
