import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart' as permission;

/// Utility class for handling runtime permissions using the
/// [permission_handler](https://pub.dev/packages/permission_handler) package.
///
/// Provides convenience methods for checking and requesting
/// microphone access, as well as opening the app's settings screen.
class PermissionUtils {
  /// Private constructor to prevent instantiation.
  const PermissionUtils._();

  /// Checks and requests **microphone permission**.
  ///
  /// Returns:
  /// - `true` if the microphone permission is already granted or becomes
  ///   granted after requesting.
  /// - `false` if the permission is denied, permanently denied, restricted,
  ///   or limited.
  ///
  /// Usage:
  /// ```dart
  /// final hasPermission = await PermissionUtils.checkAndRequestMicrophonePermission();
  /// if (hasPermission) {
  ///   // Safe to use microphone
  /// } else {
  ///   // Show message or guide user to settings
  /// }
  /// ```
  static Future<bool> checkAndRequestMicrophonePermission() async {
    final status = await permission.Permission.microphone.status;

    debugPrint('microphone: $status');

    switch (status) {
      case permission.PermissionStatus.granted:
        return true;
      case permission.PermissionStatus.denied:
        // Request permission if denied once
        return (await permission.Permission.microphone.request()).isGranted;
      case permission.PermissionStatus.permanentlyDenied:
      case permission.PermissionStatus.restricted:
      case permission.PermissionStatus.limited:
        // These require user action in system settings
        return false;
      default:
        return false;
    }
  }

  /// Opens the app's system settings page, where the user
  /// can manually grant or revoke permissions.
  ///
  /// Safe to call if permissions are permanently denied.
  static Future<void> openAppSettings() async {
    try {
      await permission.openAppSettings();
    } catch (e) {
      debugPrint('open app settings with error: $e');
    }
  }
}
