import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';

class AppButton extends StatelessWidget {
  @deprecated
  const AppButton({
    required this.title,
    super.key,
    this.backgroundColor = AppColors.textPrimary,
    this.textColor = AppColors.textInverse,
    this.onPressed,
    this.textStyle,
    this.icon,
    this.isLoading = false,
    this.borderColor,
    this.borderRadius,
    this.padding,
  });

  AppButton.social({
    Key? key,
    required String title,
    Widget? icon,
    required VoidCallback? onPressed,
    bool isLoading = false,
  }) : this(
          key: key,
          title: title,
          onPressed: onPressed,
          isLoading: isLoading,
          icon: icon,
          backgroundColor: const Color(0xFF28C46A),
          textColor: Colors.black,
          borderRadius: BorderRadius.circular(18.r),
          padding: EdgeInsets.symmetric(horizontal: 28.w, vertical: 14.h),
        );

  final String title;
  final Color? backgroundColor;
  final Color? textColor;
  final VoidCallback? onPressed;
  final TextStyle? textStyle;
  final Widget? icon;
  final bool isLoading;
  final Color? borderColor;
  final BorderRadius? borderRadius;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width - Dimens.xxl.w,
      height: Dimens.xxxxl.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          padding: padding,
          shape: RoundedRectangleBorder(
            borderRadius: borderRadius ?? BorderRadius.circular(Dimens.xl),
            side: borderColor != null
                ? BorderSide(color: borderColor!, width: 1.5)
                : BorderSide.none,
          ),
          elevation: 0,
        ),
        child: isLoading ? _buildLoadingWidget() : _buildTextWidget(),
      ),
    );
  }

  Widget _buildLoadingWidget() {
    return const LoadingDots(color: AppColors.textInverse);
  }

  Widget _buildTextWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (icon != null) ...[
          icon!,
          SizedBox(width: Dimens.horizontalPadding15.w),
        ],
        Flexible(
          child: TypographyText(
            title,
            style: textStyle ??
                AppTypography.buttonText.copyWith(
                  fontSize: Dimens.textFontSize16.sp,
                  color: textColor,
                  overflow: TextOverflow.ellipsis,
                ),
            maxLines: 1,
          ),
        ),
      ],
    );
  }
}
