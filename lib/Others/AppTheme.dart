import 'package:fitness_force_desktop_app/MyColors.dart';
import 'package:flutter/material.dart';

/// Central design tokens shared by all screens: radii, shadows and the
/// app-wide [ThemeData]. Keep this as the single place to tweak the look
/// of cards/inputs/buttons instead of repeating styles per screen.
class AppTheme {
  AppTheme._();

  static const double radiusSmall = 10;
  static const double radius = 14;
  static const double radiusLarge = 20;

  static List<BoxShadow> get cardShadow => [
    BoxShadow(
      color: const Color(MyColors.shadowColor),
      blurRadius: 18,
      offset: const Offset(0, 6),
      spreadRadius: -6,
    ),
    BoxShadow(
      color: Colors.black.withValues(alpha: 0.03),
      blurRadius: 4,
      offset: const Offset(0, 1),
    ),
  ];

  static ThemeData get themeData {
    const themeColor = Color(MyColors.themeColor);
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: const Color(MyColors.appbackgroundColor),
      fontFamily: 'Poppins',
      colorScheme: ColorScheme.fromSeed(
        seedColor: themeColor,
        primary: themeColor,
      ),
      cardTheme: CardThemeData(
        color: const Color(MyColors.surfaceColor),
        elevation: 3,
        shadowColor: Colors.black.withValues(alpha: 0.12),
        surfaceTintColor: Colors.transparent,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(radius),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        // Intentionally no default `filled`/`fillColor` here: several
        // screens place plain TextFields on colored (non-white)
        // backgrounds and rely on a transparent fill for contrast.
        // Widgets that want a fill (TextFormField1, TextFormFieldWhiteText,
        // the login screens) set it explicitly.
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: const BorderSide(color: Color(MyColors.borderColor)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: const BorderSide(color: Color(MyColors.borderColor)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(radiusSmall),
          borderSide: const BorderSide(color: themeColor, width: 1.4),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: themeColor,
          foregroundColor: Colors.white,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusSmall),
          ),
        ),
      ),
      textSelectionTheme: const TextSelectionThemeData(cursorColor: themeColor),
    );
  }
}
