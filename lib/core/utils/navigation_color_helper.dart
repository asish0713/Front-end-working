import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sona_mobile/core/constants/colors.dart';

/// Helper class to manage system navigation bar colors across the app
/// 
/// Usage:
/// - For splash screen: NavigationColorHelper.setBlackNavigationBar()
/// - For regular pages: NavigationColorHelper.setDefaultNavigationBar()
/// - For custom colors: NavigationColorHelper.setNavigationBarColor(navigationBarColor: yourColor)
/// - For background-based colors: NavigationColorHelper.setNavigationBarForBackground(backgroundColor)
class NavigationColorHelper {
  NavigationColorHelper._();

  /// Default navigation bar color for most pages
  static const Color defaultNavigationColor = AppColors.textInverse; // White

  /// Black navigation bar color for splash screen and dark backgrounds
  static const Color blackNavigationColor = AppColors.textPrimary; // Black

  /// Sets the system UI overlay style with the specified navigation bar color
  static void setNavigationBarColor({
    required Color navigationBarColor,
    Color? statusBarColor,
    Brightness? statusBarIconBrightness,
    Brightness? navigationBarIconBrightness,
  }) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(
        statusBarColor: statusBarColor ?? Colors.transparent,
        statusBarIconBrightness: statusBarIconBrightness ?? 
            (navigationBarColor == AppColors.textPrimary ? Brightness.light : Brightness.dark),
        systemNavigationBarColor: navigationBarColor,
        systemNavigationBarIconBrightness: navigationBarIconBrightness ?? 
            (navigationBarColor == AppColors.textPrimary ? Brightness.light : Brightness.dark),
      ),
    );
  }

  /// Sets the default white navigation bar color
  static void setDefaultNavigationBar() {
    setNavigationBarColor(
      navigationBarColor: defaultNavigationColor,
      statusBarIconBrightness: Brightness.dark,
      navigationBarIconBrightness: Brightness.dark,
    );
  }

  /// Sets the black navigation bar color (for splash screen)
  static void setBlackNavigationBar() {
    setNavigationBarColor(
      navigationBarColor: blackNavigationColor,
      statusBarIconBrightness: Brightness.light,
      navigationBarIconBrightness: Brightness.light,
    );
  }

  /// Sets navigation bar color based on background color
  static void setNavigationBarForBackground(Color backgroundColor) {
    // If background is dark (black), use light icons
    // If background is light (white), use dark icons
    final isDarkBackground = backgroundColor == AppColors.textPrimary;
    
    setNavigationBarColor(
      navigationBarColor: backgroundColor,
      statusBarIconBrightness: isDarkBackground ? Brightness.light : Brightness.dark,
      navigationBarIconBrightness: isDarkBackground ? Brightness.light : Brightness.dark,
    );
  }


  /// Sets default navigation bar color in post-frame callback
  static void setDefaultNavigationBarInPostFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setDefaultNavigationBar();
    });
  }

  /// Sets black navigation bar color in post-frame callback
  static void setBlackNavigationBarInPostFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setBlackNavigationBar();
    });
  }

  /// Force reset navigation bar color with a small delay to ensure it takes effect
  static void forceResetNavigationBar(Color navigationBarColor) {
    setNavigationBarColor(navigationBarColor: navigationBarColor);
    
    // Set it again after a small delay to ensure it takes effect
    Future.delayed(const Duration(milliseconds: 100), () {
      setNavigationBarColor(navigationBarColor: navigationBarColor);
    });
  }

  static void setBackgroundNavigationBarInPostFrame(Color backgroundColor) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setNavigationBarForBackground(backgroundColor);
    });
  }
}
