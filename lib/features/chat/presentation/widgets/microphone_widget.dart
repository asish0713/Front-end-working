import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';

/// A widget that displays a microphone icon with a level indicator.
/// The level indicator is a shadow that expands and contracts based on the audio level.
class MicrophoneWidget extends StatelessWidget {
  /// The audio level, from 0.0 to 1.0.
  final double level;
  /// The background color of the widget.
  final Color backgroundColor;
  /// The asset name for the microphone icon.
  final String icon;
  /// The callback that is called when the widget is tapped.
  final VoidCallback? onPressed;

  /// Creates a [MicrophoneWidget].
  const MicrophoneWidget({
    super.key,
    this.level = 0.0,
    required this.backgroundColor,
    required this.icon,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    // A material widget to provide a circular shape and elevation.
    return Material(
      shape: const CircleBorder(),
      elevation: 2, // Shadow depth
      color: backgroundColor, // Button background color
      // The container for the microphone icon and level indicator.
      child: Container(
        decoration: BoxDecoration(
          boxShadow: [
            // Show a shadow if the level is not 0.
            if (level != 0.0)
              BoxShadow(
                blurRadius: .26,
                spreadRadius: level * 1.5,
                color: AppColors.buttonColor.withAlpha(50),
              ),
          ],
          borderRadius: BorderRadius.all(
            // The border radius changes based on the level to create a pulsating effect.
            Radius.circular(level != 0.0 ? Dimens.xxxxll : 0),
          ),
        ),
        width: Dimens.iconHeight1.w, // Custom width
        height: Dimens.iconHeight1.w, // Custom height
        // The icon button for the microphone.
        child: IconButton(
          icon: SvgImageWidget(assetName: icon),
          onPressed: () => onPressed?.call(), // Handle mic action
        ),
      ),
    );
  }
}