import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/widgets/linkedIn_webview_handler.dart';

/// Utility class for handling LinkedIn sign-in flow.
///
/// Wraps the [LinkedInWebViewHandler] widget in a `MaterialPageRoute`
/// to display the LinkedIn OAuth login page inside a web view, and returns
/// the authentication result.
///
/// Example usage:
/// ```dart
/// await LinkedInSignInUtils.signInWithLinkedIn(
///   context,
///   config: LinkedInConfig(
///     initialUrl: "https://www.linkedin.com/oauth/v2/authorization?...",
///     redirectUrl: "your-app-redirect-url",
///   ),
///   onGetAuthToken: (LinkedInResponse? response) {
///     if (response != null) {
///       print("Access token: ${response.accessToken}");
///     } else {
///       print("Sign in cancelled or failed");
///     }
///   },
/// );
/// ```
class LinkedInSignInUtils {
  /// Opens a LinkedIn sign-in flow inside a WebView.
  ///
  /// - [context] is required to push the route.
  /// - [config] contains LinkedIn OAuth configuration values like
  ///   the authorization [initialUrl] and [redirectUrl].
  /// - [appBar] (optional) allows you to customize the `AppBar`
  ///   displayed above the web view.
  /// - [onGetAuthToken] (optional) is a callback fired when authentication
  ///   is complete, passing a [LinkedInResponse] if successful,
  ///   or `null` if sign-in failed or was cancelled.
  /// - [destroySession] indicates whether to clear cookies/session before login.
  ///
  /// Returns a [Future] that resolves when the sign-in flow is finished.
  static Future<void> signInWithLinkedIn(
    BuildContext context, {
    required LinkedInConfig config,
    PreferredSizeWidget? appBar,
    Function(LinkedInResponse?)? onGetAuthToken,
    bool destroySession = true,
  }) async {
    final result = await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (context) => LinkedInWebViewHandler(
          appBar: appBar,
          destroySession: destroySession,
          initialUrl: config.initialUrl,
          redirectUrl: config.redirectUrl,
        ),
        fullscreenDialog: true,
      ),
    );

    // Notify caller with LinkedInResponse or null
    if (result is LinkedInResponse) {
      onGetAuthToken?.call(result);
    } else {
      onGetAuthToken?.call(null);
    }
  }
}
