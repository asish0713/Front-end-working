import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';

/// Utility class that provides helper methods for
/// device- and screen-related operations.
///
/// Includes methods for keyboard handling, orientation checks,
/// and responsive size scaling.
class DeviceUtils {
  /// Hides the soft keyboard if it is currently open.
  static void hideKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  /// Returns `true` if the current orientation is [Orientation.portrait].
  static bool isPortrait(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.portrait;

  /// Returns `true` if the current orientation is [Orientation.landscape].
  static bool isLandscape(BuildContext context) =>
      MediaQuery.of(context).orientation == Orientation.landscape;

  /// Returns a scaled size based on the given [scale] and the
  /// shorter screen dimension (width in portrait, height in landscape).
  ///
  /// Useful for building responsive UI elements that adapt to orientation.
  static double getScaledSize(BuildContext context, double scale) =>
      scale *
      (MediaQuery.of(context).orientation == Orientation.portrait
          ? MediaQuery.of(context).size.width
          : MediaQuery.of(context).size.height);

  /// Returns a scaled size based on the given [scale] and the screen width.
  static double getScaledWidth(BuildContext context, double scale) =>
      scale * MediaQuery.of(context).size.width;

  /// Returns a scaled size based on the given [scale] and the screen height.
  static double getScaledHeight(BuildContext context, double scale) =>
      scale * MediaQuery.of(context).size.height;
}

/// Extension methods on [BuildContext] to make accessing
/// common device utilities more concise.
///
/// Example:
/// ```dart
/// if (context.isUnfolded) {
///   // Do something for larger screens
/// }
///
/// context.hideKeyboard();
/// ```
extension DeviceExtension on BuildContext {
  /// The bottom safe area padding of the device (e.g., iPhone notch area).
  double get bottom => MediaQuery.of(this).padding.bottom;

  /// The active localization instance, allowing access to translated strings.
  L10n get language => L10n.of(this)!;

  /// Returns `true` if the device screen width is greater than 600,
  /// indicating an unfolded or tablet-like device.
  bool get isUnfolded => MediaQuery.of(this).size.width > 600;

  /// Hides the soft keyboard, if open.
  void hideKeyboard() => DeviceUtils.hideKeyboard(this);
}
