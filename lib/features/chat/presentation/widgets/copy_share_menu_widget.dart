import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/menu_item.dart';

/// A widget that displays a menu for copy and share actions.
/// It provides visual feedback when an action is being performed.
class CopyShareMenuWidget extends StatefulWidget {
  /// Creates a [CopyShareMenuWidget].
  const CopyShareMenuWidget({
    required this.onCopy,
    required this.onShare,
    super.key,
  });

  /// Callback function for the copy action.
  final VoidCallback onCopy;

  /// Callback function for the share action.
  final VoidCallback onShare;

  @override
  State<CopyShareMenuWidget> createState() => _CopyShareMenuWidgetState();
}

/// The state for [CopyShareMenuWidget].
/// Manages the visual state of the copy and share menu items.
class _CopyShareMenuWidgetState extends State<CopyShareMenuWidget> {
  // State variables to track if copy or share is active for visual feedback.
  bool isCopy = false;
  bool isShare = false;

  /// Handles the copy action.
  /// Sets `isCopy` to true, waits for a short duration, then sets it back to false,
  /// and finally calls the `onCopy` callback.
  Future<void> handleCopy() async {
    setState(() {
      isCopy = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      isCopy = false;
    });

    widget.onCopy();
  }

  /// Handles the share action.
  /// Sets `isShare` to true, waits for a short duration, then sets it back to false,
  /// and finally calls the `onShare` callback.
  Future<void> handleShare() async {
    setState(() {
      isShare = true;
    });

    await Future.delayed(const Duration(milliseconds: 500));

    setState(() {
      isShare = false;
    });

    widget.onShare();
  }

  @override
  Widget build(BuildContext context) {
    // Arranges the menu items in a vertical column.
    return Column(
      children: [
        // Menu item for the copy action.
        MenuItem(
          // The image changes based on whether the copy action is active.
          imagePath: isCopy ? Assets.buttonActive : Assets.button,
          label: L10n.of(context)!.copy,
          // The text color changes based on whether the copy action is active.
          color: isCopy ? Colors.white : AppColors.textColor,
          onTap: handleCopy,
        ),
        // Menu item for the share action.
        MenuItem(
          // The image changes based on whether the share action is active.
          imagePath: isShare
              ? Assets.buttonRectangleActive
              : Assets.buttonRectangle,
          label: L10n.of(context)!.share,
          // The text color changes based on whether the share action is active.
          color: isShare ? Colors.white : AppColors.textColor,
          onTap: handleShare,
        ),
      ],
    );
  }
}
