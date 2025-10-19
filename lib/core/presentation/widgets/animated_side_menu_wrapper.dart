import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/presentation/widgets/side_menu_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';

/// A wrapper widget that provides an animated side menu for any child content.
///
/// The menu slides in from the left with an overlay, and the main content
/// slides to the right. Supports animated menu icon and toggle callbacks.
class AnimatedSideMenuWrapper extends StatefulWidget {
  /// The main content of the page.
  final Widget child;

  /// Whether the side menu is currently open.
  final bool isMenuOpen;

  /// Callback to toggle the menu state.
  ///
  /// Receives an optional boolean parameter when the menu is closed.
  final ValueSetter<bool?> onToggleMenu;

  const AnimatedSideMenuWrapper({
    super.key,
    required this.child,
    required this.isMenuOpen,
    required this.onToggleMenu,
  });

  @override
  State<AnimatedSideMenuWrapper> createState() =>
      _AnimatedSideMenuWrapperState();
}

class _AnimatedSideMenuWrapperState extends State<AnimatedSideMenuWrapper>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _iconController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _overlayAnimation;

  bool _showSideMenu = false;

  @override
  void initState() {
    super.initState();

    // Controller for content sliding animation
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    // Controller for menu icon color animation
    _iconController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    // Slide animation for main content
    _slideAnimation = Tween<Offset>(
      begin: Offset.zero,
      end: const Offset(0.7, 0), // Move 70% to the right
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeInOut),
    );

    // Overlay opacity animation
    _overlayAnimation = Tween<double>(
      begin: 0.0,
      end: 0.5, // 50% opacity
    ).animate(
      CurvedAnimation(parent: _slideController, curve: Curves.easeInOut),
    );

    // Icon color animation removed (was unused)
  }

  @override
  void didUpdateWidget(AnimatedSideMenuWrapper oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.isMenuOpen != oldWidget.isMenuOpen) {
      if (widget.isMenuOpen) {
        setState(() {
          _showSideMenu = true;
        });
        _slideController.forward();
        _iconController.forward();
      } else {
        _slideController.reverse().then((_) {
          if (mounted) {
            setState(() {
              _showSideMenu = false;
            });
          }
        });
        _iconController.reverse();
      }
    }
  }

  @override
  void dispose() {
    _slideController.dispose();
    _iconController.dispose();
    super.dispose();
  }

  /// Closes the menu and triggers the [onToggleMenu] callback.
  void _closeMenu(bool? newMessage) {
    widget.onToggleMenu(newMessage);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main content with slide animation
          AnimatedBuilder(
            animation: _slideController,
            builder: (context, child) {
              return SlideTransition(
                position: _slideAnimation,
                child: widget.child,
              );
            },
          ),

          // Semi-transparent overlay when menu is open
          if (_showSideMenu)
            AnimatedBuilder(
              animation: _overlayAnimation,
              builder: (context, child) {
                return Positioned.fill(
                  child: GestureDetector(
                    onTap: () => _closeMenu(null),
                    child: Container(
                      color: Colors.black.withOpacity(_overlayAnimation.value),
                    ),
                  ),
                );
              },
            ),

          // Side menu panel
          if (_showSideMenu)
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(-1, 0),
                  end: Offset.zero,
                ).animate(
                  CurvedAnimation(
                    parent: _slideController,
                    curve: Curves.easeInOut,
                  ),
                ),
                child: SideMenuWidget(onClose: _closeMenu),
              ),
            ),
        ],
      ),
    );
  }

  /// Returns an animated menu icon that reacts to the menu state.
  Widget getAnimatedMenuIcon() {
    return AnimatedBuilder(
      animation: _iconController,
      builder: (context, child) {
        return Hero(
          tag: 'menu_icon',
          child: SvgImageWidget(assetName: Assets.menuActive),
        );
      },
    );
  }
}
