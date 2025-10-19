import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';

/// A widget for composing chat messages.
/// This widget provides a text input field for users to type messages.
class ChatComposer extends StatelessWidget {
  /// Creates a [ChatComposer].
  const ChatComposer({
    required this.textController,
    required this.onTextChanged,
    this.focusNode,
    super.key,
  });

  /// The text editing controller for the input field.
  final TextEditingController textController;

  /// The focus node for the input field.
  final FocusNode? focusNode;

  /// Callback function when the text changes.
  final Function(String) onTextChanged;

  @override
  Widget build(BuildContext context) {
    // A text form field for message input.
    return TextFormField(
      controller: textController,
      focusNode: focusNode,
      decoration: InputDecoration(
        // No border for a clean look.
        border: InputBorder.none,
        // Padding for the input field.
        contentPadding: EdgeInsets.symmetric(
          horizontal: Dimens.horizontalPadding20.w,
          vertical: Dimens.padding.w,
        ),
        // The hint text is a rich text with different styles.
        hint: RichText(
          text: TextSpan(
            children: [
              // Building the hint text with different parts and styles.
              buildTextSpan(
                L10n.of(context)!.hint,
                fontWeight: FontWeight.w700,
              ),
              buildTextSpan(L10n.of(context)!.hint1),
              buildTextSpan(
                L10n.of(context)!.hint2,
                fontWeight: FontWeight.w700,
              ),
              buildTextSpan(L10n.of(context)!.hint3),
              buildTextSpan(
                L10n.of(context)!.hint4,
                fontWeight: FontWeight.w700,
              ),
              // The last part of the hint depends on the device orientation.
              buildTextSpan(
                DeviceUtils.isPortrait(context)
                    ? L10n.of(context)!.hint5
                    : L10n.of(context)!.hint6,
              ),
            ],
          ),
        ),
      ),
      // Style for the text being entered.
      style: AppTypography.bodyMedium.copyWith(
        letterSpacing: 0.2,
        fontWeight: FontWeight.w500,
        fontSize: Dimens.textFontSize15,
      ),
      // The maximum number of lines depends on the device orientation.
      maxLines: DeviceUtils.isPortrait(context)
          ? Dimens.textFieldMaxLines
          : (Dimens.textFieldMaxLines / 2).toInt(),
      keyboardType: TextInputType.multiline,
      onChanged: onTextChanged,
    );
  }

  /// A helper method to build a [TextSpan] with a specific style.
  /// This is used to create the rich text hint.
  TextSpan buildTextSpan(String text, {FontWeight? fontWeight}) {
    return TextSpan(
      text: text,
      style: AppTypography.bodyMedium.copyWith(
        fontWeight: fontWeight ?? FontWeight.w500,
        letterSpacing: 0.2,
        fontSize: Dimens.textFontSize15,
      ),
    );
  }
}
