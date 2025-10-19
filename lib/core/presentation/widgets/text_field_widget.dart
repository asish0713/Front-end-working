import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';

/// A customizable text field widget with built-in styling, shadows, and
/// cursor customization.
///
/// [TextFieldWidget] wraps a [TextField] inside a decorated [Container]
/// and allows configuring padding, height, text style, max length, and
/// other parameters. It also applies a consistent theme for cursor and
/// selection color.
class TextFieldWidget extends StatelessWidget {
  /// Controller for the text field.
  final TextEditingController? controller;

  /// Focus node for managing focus state.
  final FocusNode? focusNode;

  /// Placeholder text shown when the field is empty.
  final String? hintText;

  /// Style of the placeholder text.
  final TextStyle? hintStyle;

  /// Style of the input text.
  final TextStyle? style;

  /// Callback when the text changes.
  final ValueChanged<String>? onChanged;

  /// Padding inside the text field.
  final EdgeInsets? contentPadding;

  /// Maximum allowed characters in the text field. Defaults to 25.
  final int? maxLength;

  /// Text alignment inside the field. Defaults to [TextAlign.justify].
  final TextAlign textAlign;

  /// Minimum number of lines in the text field. Defaults to 1.
  final int minLines;

  /// Maximum number of lines in the text field. Defaults to 1.
  final int? maxLines;

  /// Height of the text field container. Defaults to [Dimens.xxxxl].
  final double? height;

  /// Box shadow decoration for the container.
  final List<BoxShadow>? boxShadow;

  /// Cursor color. Defaults to [AppColors.greenColor].
  final Color cursorColor;

  /// Creates a [TextFieldWidget] with the given parameters.
  const TextFieldWidget({
    super.key,
    this.hintText,
    this.hintStyle,
    this.style,
    this.controller,
    this.focusNode,
    this.onChanged,
    this.contentPadding,
    this.maxLength = 25,
    this.minLines = 1,
    this.maxLines = 1,
    this.height = Dimens.xxxxl,
    this.textAlign = TextAlign.justify,
    this.cursorColor = AppColors.greenColor,
    this.boxShadow = const [
      BoxShadow(
        color: Color(0xFFEEEEEE),
        spreadRadius: 1,
        blurRadius: 12,
        offset: Offset(0, 3),
      ),
    ],
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height?.h,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimens.xl),
        boxShadow: boxShadow,
      ),
      child: Row(
        children: [
          Expanded(
            child: Theme(
              data: Theme.of(context).copyWith(
                textSelectionTheme: TextSelectionThemeData(
                  cursorColor: cursorColor,
                  selectionColor: cursorColor.withAlpha(50),
                ),
              ),
              child: TextField(
                maxLength: maxLength,
                minLines: minLines,
                maxLines: maxLines,
                textAlign: textAlign,
                controller: controller,
                focusNode: focusNode,
                onChanged: onChanged,
                style: style ?? AppTypography.bodyMedium,
                decoration: InputDecoration(
                  counter: const Offstage(),
                  hintText: hintText != null && hintText!.trim().isNotEmpty
                      ? hintText
                      : null,
                  border: buildBorder(),
                  focusedBorder: buildBorder(),
                  enabledBorder: buildBorder(),
                  filled: true,
                  fillColor: Colors.white,
                  hintStyle:
                      hintStyle ??
                      AppTypography.bodyMedium.copyWith(
                        color: AppColors.textPlaceholder,
                      ),
                  contentPadding:
                      contentPadding ??
                      EdgeInsets.symmetric(horizontal: Dimens.md.w),
                ),
                textCapitalization: TextCapitalization.words,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Builds a standard [OutlineInputBorder] used for the text field.
  OutlineInputBorder buildBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(Dimens.md),
      borderSide: BorderSide(
        color: AppColors.buttonGreyColor.withValues(alpha: 0.75),
      ),
    );
  }
}
