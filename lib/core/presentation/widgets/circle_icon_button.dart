import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';

/// A circular icon button with optional SVG image or custom widget.
///
/// [CircleIconButton] can be tapped or long-pressed, and provides flexible
/// customization for icon size, background color, and displayed content.
class CircleIconButton extends StatelessWidget {
  /// Width of the button (default: [Dimens.iconWidth]).
  final double iconWidth;

  /// Height of the button (default: [Dimens.iconHeight]).
  final double iconHeight;

  /// Optional custom widget displayed inside the button.
  final Widget? iconWidget;

  /// Background color of the circular button (default: [AppColors.confirmButonColor]).
  final Color backgroundColor;

  /// Optional SVG image path to display instead of [iconWidget].
  final String? imagePath;

  /// Callback triggered when the button is tapped.
  final VoidCallback? onPressed;

  /// Callback triggered when the button is long-pressed.
  final VoidCallback? onLongPress;

  /// Creates a [CircleIconButton].
  const CircleIconButton({
    super.key,
    this.iconWidget,
    this.imagePath,
    this.iconWidth = Dimens.iconWidth,
    this.iconHeight = Dimens.iconHeight,
    this.backgroundColor = AppColors.confirmButonColor,
    this.onPressed,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onPressed,
      onLongPress: onLongPress,
      child: Container(
        width: iconWidth.w,
        height: iconHeight.w,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: backgroundColor,
        ),
        child: Align(
          alignment: Alignment.center,
          child: imagePath != null
              ? SvgImageWidget(assetName: imagePath!)
              : iconWidget ??
                  Icon(
                    Icons.add,
                    color: Colors.grey.shade400,
                    size: Dimens.xl.w,
                  ),
        ),
      ),
    );
  }
}
