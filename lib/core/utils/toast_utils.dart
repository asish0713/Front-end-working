import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// A utility class for showing custom toast messages throughout the app.
///
/// This class uses the `fluttertoast` package to display toast notifications
/// with a consistent style and layout.
class ToastUtils {
  // Private constructor to prevent instantiation.
  const ToastUtils._();

  /// The FToast instance used to show custom toasts.
  static final fToast = FToast();

  /// Initializes the toast system with the given [context].
  ///
  /// This method must be called before calling [showToast], typically in
  /// the `initState` of your root widget or page.
  static void init(BuildContext context) {
    fToast.init(context);
  }

  /// Shows a custom toast with the specified [message].
  ///
  /// [gravity] determines where the toast will appear on the screen.
  /// Default is [ToastGravity.BOTTOM].
  ///
  /// [duration] specifies how long the toast will be visible. Default is
  /// 2000 milliseconds.
  ///
  /// The toast uses a container with rounded corners, padding, and a
  /// background color, displaying the [message] using the app's
  /// [TypographyText] widget with a consistent text style.
  static void showToast({
    required String message,
    ToastGravity gravity = ToastGravity.BOTTOM,
    Duration duration = const Duration(milliseconds: 2000),
    double marginBottom = Dimens.toastVerticalPadding,
  }) {
    final toast = Container(
      constraints: const BoxConstraints(minHeight: Dimens.toastHeight),
      margin: EdgeInsets.only(bottom: marginBottom),
      padding: const EdgeInsets.only(
        left: Dimens.xl,
        right: Dimens.xl,
        top: Dimens.xs,
        bottom: Dimens.xs,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimens.xl),
        color: const Color(0xFFE4E4E4),
      ),
      child: TypographyText(
        message,
        style: AppTypography.buttonTextPrimary.copyWith(
          fontSize: Dimens.textFontSize13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );

    fToast.showToast(child: toast, gravity: gravity, toastDuration: duration);
  }
}
