import 'package:flutter/material.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';

/// A custom icon button widget that shows a different asset when selected.
class IconButtonWidget extends StatefulWidget {
  /// Creates an [IconButtonWidget].
  const IconButtonWidget({
    required this.assetName,
    this.selectedAssetName,
    this.width = Dimens.iconButtonWidth,
    this.height = Dimens.iconButtonHeight,
    this.selectedIconColor = AppColors.buttonGreyColor,
    this.onPressed,
    this.milliseconds = 500,
    super.key,
  });

  /// The width of the icon button.
  final double width;
  /// The height of the icon button.
  final double height;
  /// The asset name for the icon.
  final String assetName;
  /// The asset name for the icon when it is selected.
  final String? selectedAssetName;
  /// The color of the icon when it is selected.
  final Color? selectedIconColor;
  /// The callback that is called when the button is tapped.
  final GestureTapCallback? onPressed;
  /// The duration in milliseconds to show the selected state.
  final int milliseconds;

  @override
  State<IconButtonWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<IconButtonWidget> {
  // A boolean to track if the button is selected.
  bool isSelected = false;

  /// Handles the tap event on the button.
  Future<void> onPressed() async {
    // If there is no onPressed callback, do nothing.
    if (widget.onPressed == null) {
      return;
    }

    // Set the state to selected.
    setState(() {
      isSelected = true;
    });

    // After a delay, set the state back to not selected.
    Future.delayed(Duration(milliseconds: widget.milliseconds), () {
      setState(() {
        isSelected = false;
      });
    });

    // Call the onPressed callback.
    widget.onPressed?.call();
  }

  @override
  Widget build(BuildContext context) {
    // A gesture detector to handle taps.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      // The SVG image widget that displays the icon.
      child: SvgImageWidget(
        // Use the selected asset name if the button is selected, otherwise use the default asset name.
        assetName: isSelected
            ? widget.selectedAssetName ?? widget.assetName
            : widget.assetName,
      ),
    );
  }
}