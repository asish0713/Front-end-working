import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/utils/navigation_color_helper.dart';

/// A customizable page widget that wraps a [Scaffold] with configurable
/// background color, toolbar, and navigation bar behavior.
///
/// [PlaygroundPage] handles navigation bar color setup automatically
/// using [NavigationColorHelper] and ensures the body adjusts when the
/// keyboard is open.
class PlaygroundPage extends StatelessWidget {
  /// The height of the toolbar. Defaults to `0.0`.
  final double toolbarHeight;

  /// The elevation of the AppBar. Defaults to `0.0`.
  final double elevation;

  /// The background color of the page. Defaults to [AppColors.textPrimary].
  final Color backgroundColor;

  /// The main content of the page.
  final Widget body;

  /// Optional custom AppBar. If null, a default AppBar is used.
  final PreferredSizeWidget? appBar;

  /// Whether the body should extend behind the AppBar. Defaults to `true`.
  final bool extendBodyBehindAppBar;

  /// Creates a [PlaygroundPage] with the given [body] and optional parameters.
  ///
  /// The [body] parameter is required.
  const PlaygroundPage({
    super.key,
    required this.body,
    this.backgroundColor = AppColors.textPrimary,
    this.toolbarHeight = 0.0,
    this.elevation = 0.0,
    this.appBar,
    this.extendBodyBehindAppBar = true,
  });

  @override
  Widget build(BuildContext context) {
    // Set navigation bar color based on background color
    NavigationColorHelper.setNavigationBarForBackground(backgroundColor);

    // Also set it in post-frame callback to ensure it takes effect
    NavigationColorHelper.setBackgroundNavigationBarInPostFrame(backgroundColor);

    return Scaffold(
      extendBodyBehindAppBar: extendBodyBehindAppBar,
      resizeToAvoidBottomInset: true, // Adjusts the body when keyboard is open
      appBar: appBar ??
          AppBar(
            backgroundColor: backgroundColor,
            toolbarHeight: toolbarHeight,
            elevation: elevation,
          ),
      body: Container(
        color: backgroundColor,
        width: double.infinity,
        height: double.infinity,
        child: body,
      ),
    );
  }
}
