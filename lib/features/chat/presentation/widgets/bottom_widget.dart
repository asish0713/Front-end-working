import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/circle_icon_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/utils/toast_utils.dart';
import 'package:sona_mobile/core/utils/utils.dart';

/// A widget displayed at the bottom of the chat screen, containing action buttons.
/// This widget includes buttons for adding content, animating, copying, and sharing.
class BottomWidget extends StatefulWidget {
  /// Creates a [BottomWidget].
  const BottomWidget({
    required this.text,
    super.key,
    this.isClose = false,
    this.onCopyAndShare,
    this.onAnimated,
  });

  /// The text content to be copied or shared.
  final String text;

  /// Indicates if the close button should be shown instead of the animated button.
  final bool isClose;

  /// Callback for copy and share actions.
  final VoidCallback? onCopyAndShare;

  /// Callback for animated action.
  final VoidCallback? onAnimated;

  @override
  State<BottomWidget> createState() => BottomWidgetState();
}

/// The state for [BottomWidget].
/// Manages the state of the copy and share buttons.
class BottomWidgetState extends State<BottomWidget> {
  // State variables to track if copy or share is active.
  bool _isCopy = false;
  bool _isShare = false;

  /// Resets the copy and share states to their initial values.
  void resetData() {
    setState(() {
      _isCopy = false;
      _isShare = false;
    });
  }

  /// Handles the copy action.
  /// Sets the state to indicate that copy is active, copies the text to the clipboard,
  /// and shows a toast message.
  void handleCopy() {
    // Here you would implement the copy functionality
    setState(() {
      _isCopy = true;
      _isShare = false; // Reset share state
    });

    // Copy the text to the clipboard.
    Utils.copyToClipboard(text: widget.text);
    // Show a confirmation toast.
    ToastUtils.showToast(message: L10n.of(context)!.copied);

    debugPrint('Copy action triggered');
  }

  /// Handles the share action.
  /// Sets the state to indicate that share is active and shares the text.
  Future<void> handleShare() async {
    // Here you would implement the share functionality
    setState(() {
      _isShare = true;
      _isCopy = false; // Reset copy state
    });

    try {
      // Share the text using the utility function.
      await Utils.shareText(
        text: widget.text,
        title: L10n.of(context)!.messageSelected,
      );
    } catch (e) {
      // Show an error toast if sharing fails.
      ToastUtils.showToast(message: 'Error sharing text: ${e.toString()}');
    }

    debugPrint('Share action triggered');
  }

  /// Determines which action to perform when the copy/share button is pressed.
  /// If copy or share is active, it performs that action. Otherwise, it calls the
  /// `onCopyAndShare` callback from the widget.
  Future<void> onCopyAndShare() async {
    if (_isCopy) {
      handleCopy();
    } else if (_isShare) {
      await handleShare();
    } else {
      widget.onCopyAndShare?.call();
    }
  }

  @override
  Widget build(BuildContext context) {
    // The main row containing the bottom action buttons.
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Left side button (add).
        Container(
          margin: EdgeInsets.only(left: Dimens.xl.w),
          child: const CircleIconButton(imagePath: Assets.addInActive),
        ),
        // Center button (animated or close).
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: widget.onAnimated,
          child: Container(
            width: Dimens.animationButtonSize.w,
            height: Dimens.animationButtonSize.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                // Show a shadow if the close button is visible.
                if (widget.isClose)
                  BoxShadow(
                    color: Colors.grey.shade200,
                    blurRadius: 20,
                    spreadRadius: -10,
                  ),
              ],
            ),
            child: Center(
              // Display the close icon or the animated button image.
              child: widget.isClose
                  ? const SvgImageWidget(assetName: Assets.close)
                  : Image.asset(Assets.animateButton, fit: BoxFit.cover),
            ),
          ),
        ),
        // Right side button (copy/share).
        Container(
          margin: EdgeInsets.only(right: Dimens.xl.w),
          child: CircleIconButton(
            // The icon changes based on whether copy or share is active.
            iconWidget: widget.onCopyAndShare != null
                ? SvgImageWidget(
                    assetName: _isCopy
                        ? Assets.copy
                        : (_isShare ? Assets.share : Assets.top),
                  )
                : const SvgImageWidget(assetName: Assets.topInActive),
            onPressed: onCopyAndShare,
            onLongPress: widget.onCopyAndShare,
            // The background color changes if copy or share is active.
            backgroundColor: _isCopy || _isShare
                ? AppColors.textColor
                : AppColors.confirmButonColor,
          ),
        ),
      ],
    );
  }
}
