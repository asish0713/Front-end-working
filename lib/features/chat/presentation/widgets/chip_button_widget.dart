import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';

/// A customizable chip-style button widget.
/// This widget can display text, an icon, and a loading indicator.
/// It can also be in a selected, invisible, or normal state.
class ChipButtonWidget extends StatelessWidget {
  /// Creates a [ChipButtonWidget].
  const ChipButtonWidget({
    required this.title,
    this.onPressed,
    this.textStyle,
    this.icon,
    this.isLoading = false,
    this.isSelected = false,
    this.isInvisible = false,
    super.key,
  });

  /// The text displayed on the button.
  final String title;

  /// Callback function when the button is pressed.
  final VoidCallback? onPressed;

  /// The text style for the button's title.
  final TextStyle? textStyle;

  /// An optional icon to display before the title.
  final Widget? icon;

  /// Indicates if the button is in a loading state.
  /// When true, a loading indicator is shown instead of the text.
  final bool isLoading;

  /// Indicates if the button is selected.
  /// This affects the background and text color.
  final bool isSelected;

  /// Indicates if the button is invisible.
  /// This affects the text color.
  final bool isInvisible;

  @override
  Widget build(BuildContext context) {
    // Determine the text color based on the button's state.
    final textColor = isSelected
        ? AppColors.textInverse
        : isInvisible
            ? AppColors.invisibleColor
            : AppColors.textPrimary;
    // The main container for the chip button.
    return Container(
      width: Dimens.chipButtonWidth.w,
      height: Dimens.chipButtonHeight.h,
      decoration: BoxDecoration(
        // The background color depends on the selected state.
        color: isSelected ? AppColors.greenColor : AppColors.textInverse,
        borderRadius: BorderRadius.circular(Dimens.borderRadius17),
        // A subtle shadow for a floating effect.
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 10,
          ),
        ],
      ),
      // The button itself.
      child: TextButton(
        style: TextButton.styleFrom(foregroundColor: textColor),
        onPressed: onPressed,
        // Show a loading widget or the text widget based on the loading state.
        child: isLoading
            ? _buildLoadingWidget(textColor)
            : _buildTextWidget(textColor),
      ),
    );
  }

  /// Builds the loading indicator widget.
  Widget _buildLoadingWidget(Color color) {
    return LoadingDots(color: color);
  }

  /// Builds the text widget with an optional icon.
  Widget _buildTextWidget(Color color) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // If an icon is provided, display it with some spacing.
        if (icon != null) ...[
          icon!,
          SizedBox(width: Dimens.horizontalPadding15.w),
        ],
        // The text of the button.
        Flexible(
          child: TypographyText.buttonText(
            title,
            color: color,
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
