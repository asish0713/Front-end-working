import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// A widget that represents a single item in a menu.
/// It consists of an image and a label, and it is tappable.
class MenuItem extends StatelessWidget {
  /// Creates a [MenuItem].
  const MenuItem({
    super.key,
    required this.imagePath,
    required this.label,
    this.color = AppColors.textColor,
    required this.onTap,
  });

  /// The path to the image asset for the menu item.
  final String imagePath;

  /// The label for the menu item.
  final String label;

  /// The color of the label.
  final Color color;

  /// The callback that is called when the menu item is tapped.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    // A gesture detector to handle taps on the menu item.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      // A stack to overlay the label on top of the image.
      child: Stack(
        alignment: Alignment.center,
        children: [
          // The container for the image with a box shadow.
          Container(
            height: Dimens.buttonHeight.w,
            width: Dimens.buttonWidth.w,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.shade200,
                  blurRadius: 20,
                  spreadRadius: -10,
                ),
              ],
            ),
            // The SVG image widget.
            child: SvgImageWidget(
              assetName: imagePath,
              height: Dimens.buttonHeight.w,
              width: Dimens.buttonWidth.w,
            ),
          ),
          // The label of the menu item.
          TypographyText.buttonText(label, color: color),
        ],
      ),
    );
  }
}
