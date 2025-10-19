import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/strings.dart';
import 'package:sona_mobile/core/presentation/widgets/animated_side_menu_wrapper.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

/// Mixin for pages that need side menu functionality
/// Provides common app bar with side menu toggle and animated side menu wrapper
mixin SideMenuMixin<T extends StatefulWidget> on State<T> {
  bool _showSideMenu = false;

  /// Toggle side menu visibility
  void toggleSideMenu({bool? newMessage}) {
    setState(() {
      _showSideMenu = !_showSideMenu;
    });
  }

  /// Close side menu if open
  void closeSideMenu() {
    if (_showSideMenu) {
      setState(() {
        _showSideMenu = false;
      });
    }
  }

  /// Handle tap outside to dismiss side menu
  void onDismiss() {
    closeSideMenu();
  }

  /// Get side menu state
  bool get isMenuOpen => _showSideMenu;

  /// Build app bar with side menu toggle
  /// Override [getAppBarTitle] to customize title
  /// Override [getAppBarActions] to add custom actions
  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      toolbarHeight: DeviceUtils.isPortrait(context)
          ? Dimens.toolbarHeight
          : null,
      title: getAppBarTitle() == Strings.appName
          ? Assets.images.chat.sona.svg()
          : TypographyText(
              getAppBarTitle(),
            ),
      centerTitle: true,
      backgroundColor: AppColors.white,
      leading: IconButton(
        icon: Hero(
          tag: 'menu_icon',
          child: Assets.images.chat.menuActive.svg(),
        ),
        onPressed: toggleSideMenu,
      ),
      actions: getAppBarActions(context),
      scrolledUnderElevation: 0,
    );
  }

  /// Build scaffold with animated side menu wrapper
  /// [body] is the main content of the page
  Widget buildScaffoldWithSideMenu({
    required Widget body,
    Color? backgroundColor,
  }) {
    return AnimatedSideMenuWrapper(
      isMenuOpen: _showSideMenu,
      onToggleMenu: (v) => toggleSideMenu(newMessage: v),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onDismiss,
        child: Scaffold(
          backgroundColor: backgroundColor ?? AppColors.white,
          appBar: buildAppBar(context),
          body: body,
        ),
      ),
    );
  }

  /// Override this method to customize app bar title
  /// Default returns app name
  String getAppBarTitle() => Strings.appName;

  /// Override this method to add custom actions to app bar
  /// Default returns empty list
  List<Widget> getAppBarActions(BuildContext context) => [];

  /// Override this method to handle custom side menu item taps
  /// Called when a side menu item is tapped
  void onSideMenuItemTap(String route) {
    // Default implementation - override in implementing class
  }
}

/// Configuration class for side menu pages
class SideMenuConfig {
  final String title;
  final List<Widget> actions;
  final Color? backgroundColor;
  final bool showSideMenu;

  const SideMenuConfig({
    this.title = Strings.appName,
    this.actions = const [],
    this.backgroundColor,
    this.showSideMenu = true,
  });
}

/// Extension to provide common side menu functionality
extension SideMenuExtension on State {
  /// Helper method to create a standard action button
  Widget createActionButton({
    required VoidCallback onPressed,
    required Widget icon,
    String? tooltip,
  }) {
    return IconButton(onPressed: onPressed, icon: icon, tooltip: tooltip);
  }

  /// Helper method to create a hero-wrapped menu icon
  Widget createMenuIcon({Color? color}) {
    return Hero(tag: 'menu_icon', child: Assets.images.chat.menuActive.svg());
  }
}
