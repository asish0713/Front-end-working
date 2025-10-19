import 'package:flutter/material.dart';

/// This file contains all the colors used in the app.
/// It is a good practice to keep all the colors in a single file to maintain consistency.
/// A class that holds the colors for the app.
class AppColors {
  AppColors._(); // this basically makes it so you can instantiate this class

  /// The orange color swatch.
  static const Map<int, Color> orange = <int, Color>{
    50: Color(0xFFFCF2E7),
    100: Color(0xFFF8DEC3),
    200: Color(0xFFF3C89C),
    300: Color(0xFFEEB274),
    400: Color(0xFFEAA256),
    500: Color(0xFFE69138),
    600: Color(0xFFE38932),
    700: Color(0xFFDF7E2B),
    800: Color(0xFFDB7424),
    900: Color(0xFFD56217),
  };

  // Typography Colors
  /// Primary text color (black).
  static const Color textPrimary = Color(
    0xFF000000,
  ); // Primary text color (black)
  /// Inverse text color (white).
  static const Color textInverse = Color(
    0xFFFFFFFF,
  ); // Inverse text color (white)
  /// Link color (blue).
  static const Color textLink = Color(0xFF1B6EF3); // Link color (blue)
  /// Placeholder text color (light gray).
  static const Color textPlaceholder = Color(
    0xFFACAAA3,
  ); // Placeholder text color (light gray)

  // Legacy colors (keeping for backward compatibility)
  /// The text color.
  static const Color textColor = textPrimary;

  /// The white color.
  static const Color white = textInverse;

  /// The black color.
  static const Color black = textPrimary;

  /// The input color.
  static const Color inputColor = Color(0xFFFBFAF9);

  /// The hint color.
  static const Color hintColor = textPlaceholder;

  /// The button color.
  static const Color buttonColor = Color(0xFF1B6EF3);

  /// The visible button color.
  static const Color visibleButtonColor = Color(0xFFCBC9C3);

  /// The confirm button color.
  static const Color confirmButonColor = Color(0xFFF6F5F4);

  /// The grey color.
  static const Color grey = Color(0xFF8A8881);

  /// The button grey color.
  static const Color buttonGreyColor = Color(0xB3CBC9C3);

  /// The text grey color.
  static const Color textGreyColor = Color(0xFF6D6D72);

  /// The text secondary color.
  static const Color textSecondaryColor = Color(0xFFBBB9B9);

  /// The error color.
  static const Color error = Color(0xFFFF0004);

  /// The transparent color.
  static const Color transparent = Colors.transparent;

  /// The green color.
  static const Color greenColor = Color(0xFF23AF5E);

  /// The orange color.
  static const Color orangeColor = Color(0xFFE55720);

  /// The border color.
  static const Color borderColor = Color(0xFFE1DFDB);

  /// The border text field color.
  static const Color borderTextFieldColor = Color(0xCBC9C3BF);

  /// The grey color.
  static const Color greyColor = Color(0xFF5F5D57);

  /// The grey light color.
  static const Color greyLightColor = Color(0xFFF0F0F0);

  /// The invisible color.
  static const Color invisibleColor = Color(0xFFBBBBBB);

  /// The success color.
  static const Color successColor = Color(0xFF23AF5E);

  /// The shadow color.
  static const Color shadowColor = Color(0xFF000000);

  // Primary color
  /// The primary color.
  static const Color primary = Color(0xFF1B6EF3);

  // Dashboard specific colors
  /// The dashboard toggle background color.
  static const Color dashboardToggleBackground = Color(0xFFEFEDEB);

  /// The dashboard shadow color.
  static const Color dashboardShadow = Color(0x3F000000);

  // Background colors
  /// The background color.
  static const Color backgroundColor = Color(0xFFF6F5F4);

  // Profile specific colors
  /// The profile section background color.
  static const Color profileSectionBackground = Color(0xFFFBFAF9);

  /// The profile section title color.
  static const Color profileSectionTitle = Color(0xFFA09D9A);

  /// The search bar color.
  static const Color searchBarColor = Color(0xFFF5F5F5);

  /// The star color.
  static const Color starColor = Color(0xFF0091FE);

  /// The dropdown color.
  static const Color dropdownColor = Color(0xFFF8F8F8);
}
