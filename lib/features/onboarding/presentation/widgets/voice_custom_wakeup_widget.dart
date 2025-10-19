import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/text_field_widget.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';

/// Widget for customizing the wakeup phrase for voice avatar during onboarding.
/// Allows user to enter a custom phrase, skip, or continue.
class VoiceCustomWakeupWidget extends BasePage {
  const VoiceCustomWakeupWidget({
    required this.text,
    required this.onContinue,
    super.key,
  });

  /// Initial text for the wakeup phrase.
  final String? text;

  /// Callback when continue is pressed, returns the entered phrase.
  final ValueChanged<String?> onContinue;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _VoiceCustomWakeupWidget(
      onContinue: onContinue,
      text: text,
    );
  }
}

/// Internal stateful widget for handling UI and input logic.
class _VoiceCustomWakeupWidget extends StatefulWidget {
  const _VoiceCustomWakeupWidget({
    required this.text,
    required this.onContinue,
  });

  final String? text;
  final ValueChanged<String?> onContinue;

  @override
  State<_VoiceCustomWakeupWidget> createState() =>
      _VoiceCustomWakeupWidgetState();
}

/// State class for [_VoiceCustomWakeupWidget].
/// Manages text input, skip/continue actions, and UI updates.
class _VoiceCustomWakeupWidgetState extends State<_VoiceCustomWakeupWidget> {
  /// Controller for the wakeup phrase text field.
  final textController = TextEditingController(text: '');

  /// Focus node for the text field.
  final focusNode = FocusNode();

  /// Whether the user is typing a non-empty phrase.
  bool isTyping = false;

  @override
  void initState() {
    textController
      ..addListener(() => onTextChanged(textController.text))
      ..text = widget.text ?? '';
    super.initState();
  }

  @override
  void dispose() {
    textController.removeListener(() => onTextChanged(textController.text));
    super.dispose();
  }

  /// Handles continue button press.
  void onContinue() {
    if (!isTyping) return;

    DeviceUtils.hideKeyboard(context);
    widget.onContinue.call(textController.text.trim());
  }

  /// Handles skip button press.
  void onSkip() {
    DeviceUtils.hideKeyboard(context);
    widget.onContinue.call(widget.text);
  }

  /// Handles text field changes.
  void onTextChanged(String text) {
    final shouldBeTyping = text.trim().isNotEmpty;
    if (shouldBeTyping != isTyping) {
      setState(() {
        isTyping = shouldBeTyping;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Dismiss keyboard when tapping outside.
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      child: SafeArea(child: _buildBody()),
      onTap: () => DeviceUtils.hideKeyboard(context),
    );
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: EdgeInsets.only(top: Dimens.lineHeight34.h),
          child: _buildContent(context),
        ),

        // Custom wakeup phrase input field.
        Flexible(
          child: Padding(
            padding: const EdgeInsets.only(
              left: Dimens.padding,
              right: Dimens.padding,
            ),
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: focusNode.requestFocus,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  IgnorePointer(
                    child: TextFieldWidget(
                      textAlign: TextAlign.center,
                      controller: textController,
                      focusNode: focusNode,
                      onChanged: onTextChanged,
                    ),
                  ),
                  if (!isTyping)
                    TypographyText.bodyMedium(L10n.of(context)!.customCallHint),
                ],
              ),
            ),
          ),
        ),

        // Skip and continue buttons.
        _buildButtons(context),
      ],
    );
  }

  /// Builds the title content.
  Widget _buildContent(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TypographyText.heading3(
          L10n.of(context)!.customCallTitle,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  /// Builds the skip and continue buttons.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        TypographyText.linkTextMedium(
          L10n.of(context)!.skip,
          onTap: onSkip,
          color: AppColors.textPrimary,
        ),
        SizedBox(height: Dimens.xxxxxll.h),
        AppButton(
          title: L10n.of(context)!.onboardingContinue,
          onPressed: onContinue,
          backgroundColor: isTyping
              ? AppColors.textPrimary
              : AppColors.buttonGreyColor,
          textColor: isTyping ? AppColors.textInverse : AppColors.textGreyColor,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
