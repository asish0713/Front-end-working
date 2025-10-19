import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

/// A utility class providing commonly used helper methods.
///
/// This includes JSON decoding, clipboard operations, sharing text,
/// widget measurements, and numeric rounding functions.
class Utils {
  /// Decodes a JSON [message] string into a `Map<String, dynamic>`.
  ///
  /// Returns `null` if the message cannot be decoded or is not a map.
  static Map<String, dynamic>? decodeData(String message) {
    try {
      final decoded = jsonDecode(message);
      if (decoded is Map<String, dynamic>) {
        return decoded;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  /// Copies the given [text] to the system clipboard.
  ///
  /// Returns a `Future` that completes when the operation finishes.
  static Future<void> copyToClipboard({required String text}) async =>
      Clipboard.setData(ClipboardData(text: text));

  /// Shares [text] using the platform's share sheet.
  ///
  /// Optionally, a [title] can be provided. Returns a [ShareResult]
  /// indicating the result of the share operation.
  static Future<ShareResult> shareText({
    required String text,
    String title = '',
  }) async =>
      SharePlus.instance.share(ShareParams(text: text, title: title));

  /// Returns the local rectangle of the caret for a given [lastTextPosition]
  /// in the [renderEditable] widget.
  ///
  /// Useful for positioning overlays like suggestions or tooltips.
  static Rect getLocalRectForCaret(
    RenderEditable renderEditable,
    TextPosition lastTextPosition,
  ) {
    return renderEditable.getLocalRectForCaret(lastTextPosition);
  }

  /// Returns the [RenderBox] associated with a [globalKey].
  ///
  /// Returns `null` if the key is null or the render object cannot be found.
  static RenderBox? getRenderBox(GlobalKey? globalKey) =>
      globalKey?.currentContext?.findRenderObject() as RenderBox?;

  /// Rounds a [value] to the specified number of [decimals].
  ///
  /// Default is 2 decimals. Example: `roundDecimals(3.14159) => 3.14`.
  static double roundDecimals(double value, {int decimals = 2}) =>
      double.parse(value.toStringAsFixed(decimals));

  /// Rounds the absolute value of [value] to the specified number of [decimals].
  ///
  /// Returns a positive number. Example: `roundPositive(-3.14159) => 3.14`.
  static double roundPositive(double value, {int decimals = 2}) {
    double factor = pow(10, decimals).toDouble();
    return (value.abs() * factor).round() / factor;
  }
}
