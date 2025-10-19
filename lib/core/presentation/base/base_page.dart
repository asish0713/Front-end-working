import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/base/base_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/toast_utils.dart';

/// Base class for all pages in the application.
///
/// Provides common UI utilities such as loading overlays, error dialogs,
/// navigation helpers, and toast messages.
abstract class BasePage extends BaseWidget {
  /// Creates a [BasePage] instance.
  const BasePage({super.key});

  /// Shows a modal loading overlay with a [CircularProgressIndicator].
  ///
  /// The overlay is non-dismissible by the user.
  void showLoadingOverlay(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );
  }

  /// Hides the currently displayed loading overlay, if any.
  void hideLoadingOverlay(BuildContext context) {
    if (Navigator.canPop(context)) Navigator.pop(context);
  }

  /// Displays an error dialog with a [title] and [message].
  ///
  /// Optionally, a [confirmText] button can be added, which triggers
  /// [onConfirm] when pressed.
  void showErrorDialog({
    required BuildContext context,
    required String title,
    required String message,
    String? confirmText,
    VoidCallback? onConfirm,
  }) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.white,
        title: TypographyText.heading3(title),
        content: TypographyText.bodyMedium(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: TypographyText.bodyMedium('Cancel'),
          ),
          if (confirmText != null)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                onConfirm?.call();
              },
              child: TypographyText.bodyMedium(confirmText),
            ),
        ],
      ),
    );
  }

  /// Navigates to [page] by replacing the current route.
  void navigateWithReplacement(BuildContext context, Widget page) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Navigates to [page] and returns a result of type [T] when the page pops.
  Future<T?> navigateForResult<T>(BuildContext context, Widget page) async {
    return await Navigator.push<T>(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  /// Pops the current page and returns an optional [result].
  void goBackWithResult<T>(BuildContext context, [T? result]) {
    Navigator.pop(context, result);
  }

  /// Pops the current page with an optional [result].
  void goBack(BuildContext context, {dynamic result}) {
    Navigator.pop(context, result);
  }

  /// Shows a toast message using [ToastUtils].
  void showToast(BuildContext context, String message) {
    ToastUtils.showToast(message: message);
  }
}
