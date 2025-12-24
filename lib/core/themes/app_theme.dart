import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: false,
      brightness: Brightness.light,
      fontFamily: 'Roboto',
      appBarTheme: const AppBarTheme(
        backgroundColor: Kcolors.background,
        elevation: 0,
      ),
      scaffoldBackgroundColor: Kcolors.background,

      colorScheme: const ColorScheme.light(
        primary: Kcolors.primary,
        secondary: Kcolors.secondary,
        surface: Kcolors.surface,
      ),

      dividerColor: Kcolors.stroke,

      iconTheme: const IconThemeData(color: Kcolors.icon, size: 20),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Kcolors.surface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 14,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Kcolors.stroke),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Kcolors.stroke),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Kcolors.textPrimary, width: 2),
        ),

        hintStyle: const TextStyle(color: Kcolors.textSecondary, fontSize: 14),
      ),
    );
  }
}
