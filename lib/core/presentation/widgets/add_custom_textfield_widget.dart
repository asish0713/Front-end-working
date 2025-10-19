import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/text_field_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// A custom text field widget with add and cancel actions.
///
/// Provides an input field with a cancel icon on the left and an "Add" button
/// on the right. The "Add" button is enabled only when the input text is not empty.
class AddCustomTextFieldWidget extends StatelessWidget {
  /// Creates an [AddCustomTextFieldWidget].
  ///
  /// [textController] controls the input text.
  /// [onChanged] is called whenever the text changes.
  /// [onAddCustom] is called when the "Add" button is pressed.
  /// [onCancel] is called when the cancel icon is tapped.
  /// [hintText] is displayed when the field is empty.
  /// [focusNode] is optional to control focus.
  const AddCustomTextFieldWidget({
    required this.textController,
    required this.onChanged,
    this.onAddCustom,
    this.onCancel,
    this.hintText = '',
    this.focusNode,
    super.key,
  });

  /// Controller for the input text.
  final TextEditingController textController;

  /// Callback for text changes.
  final ValueChanged<String>? onChanged;

  /// Callback when the "Add" button is pressed.
  final VoidCallback? onAddCustom;

  /// Callback when the cancel icon is tapped.
  final VoidCallback? onCancel;

  /// Hint text displayed inside the text field.
  final String hintText;

  /// Optional focus node for the text field.
  final FocusNode? focusNode;

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.centerRight,
      children: [
        Row(
          children: [
            // Cancel icon
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onCancel,
              child: const SvgImageWidget(assetName: Assets.cancel),
            ),
            SizedBox(width: Dimens.sm.w),
            // Input field
            Expanded(
              child: TextFieldWidget(
                hintText: hintText,
                controller: textController,
                focusNode: focusNode,
                onChanged: onChanged,
                contentPadding: const EdgeInsets.only(
                  left: Dimens.md,
                  right: Dimens.inputPadding,
                ),
              ),
            ),
          ],
        ),
        // Add button
        Positioned(
          right: Dimens.xxss.w,
          child: SizedBox(
            height: Dimens.iconButtonHeight,
            child: ElevatedButton(
              onPressed: onAddCustom,
              style: ElevatedButton.styleFrom(
                backgroundColor: textController.text.isNotEmpty
                    ? AppColors.textPrimary
                    : AppColors.visibleButtonColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(Dimens.borderRadius14),
                ),
                padding: EdgeInsets.symmetric(horizontal: Dimens.md.w),
              ),
              child: Center(
                child: TypographyText.buttonText(
                  L10n.of(context)!.add,
                  color: textController.text.isNotEmpty
                      ? AppColors.confirmButonColor
                      : AppColors.textGreyColor,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
