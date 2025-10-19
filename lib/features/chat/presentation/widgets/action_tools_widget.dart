import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/icon_button_widget.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/microphone_widget.dart';

/// A widget that displays a row of action tools for chat.
/// This widget arranges various icon buttons and a microphone widget in a horizontal layout.
class ActionToolsWidget extends StatelessWidget {
  /// Creates an [ActionToolsWidget].
  const ActionToolsWidget({
    super.key,
    required this.isActive,
    required this.isVoice,
    required this.level,
    this.onProofread,
    this.onTranslate,
    this.onRegenerated,
    this.onBack,
    this.onNext,
    this.onMic,
  });

  ///
  /// The [isActive] and [isVoice] parameters control the visual state of the widgets.
  /// The [level] parameter is used for the microphone animation.
  /// The various `on...` callbacks are for handling user interactions.
  /// Indicates if the tools are active. This is used to determine
  /// whether the buttons should be enabled and which assets to display.
  final bool isActive;

  /// Indicates if voice input is active. This controls the appearance of the microphone widget.
  final bool isVoice;

  /// The sound level for the microphone, used for visual feedback.
  final double level;

  /// Callback for proofread action. Triggered when the proofread button is pressed.
  final Function()? onProofread;

  /// Callback for translate action. Triggered when the translate button is pressed.
  final Function()? onTranslate;

  /// Callback for regenerated action. Triggered when the regenerated button is pressed.
  final Function()? onRegenerated;

  /// Callback for back action. Triggered when the back button is pressed.
  final Function()? onBack;

  /// Callback for next action. Triggered when the next button is pressed.
  final Function()? onNext;

  /// Callback for microphone action. Triggered when the microphone button is pressed.
  final Function()? onMic;

  @override
  Widget build(BuildContext context) {
    // The main container for the action tools, arranged in a row.
    return Row(
      children: [
        // Spacer to provide some padding on the left.
        SizedBox(width: Dimens.lg.w),
        // Proofread button.
        IconButtonWidget(
          // The asset changes based on whether the button is active and the callback is provided.
          assetName: isActive && onProofread != null
              ? Assets.proofread
              : Assets.proofreadInActive,
          // The button is disabled if not active or if no callback is provided.
          onPressed: !isActive || onProofread == null
              ? null
              : () => onProofread?.call(), // Handle Proofread action
        ),
        // Spacer between buttons.
        SizedBox(width: Dimens.lineWidth.w),
        // Translate button.
        IconButtonWidget(
          // The asset for the translate button.
          assetName: !isActive || onTranslate == null
              ? Assets.translate
              : Assets.translate,
          // The button is disabled if not active or if no callback is provided.
          onPressed: !isActive || onTranslate == null
              ? null
              : () => onTranslate?.call(), // Handle translate action
        ),
        // Spacer between buttons.
        SizedBox(width: Dimens.lineWidth.w),
        // Regenerate button.
        IconButtonWidget(
          // The asset changes based on whether the button is active and the callback is provided.
          assetName: isActive && onRegenerated != null
              ? Assets.regenerated
              : Assets.regeneratedInActive,
          // The button is disabled if not active or if no callback is provided.
          onPressed: !isActive || onRegenerated == null
              ? null
              : () => onRegenerated?.call(), // Handle regenerate action
        ),
        // Spacer between buttons.
        SizedBox(width: Dimens.lineWidth.w),
        // Back button.
        IconButtonWidget(
          // The asset changes based on whether the button is active and the callback is provided.
          assetName: isActive && onBack != null
              ? Assets.back
              : Assets.backInActive,
          // The button is disabled if not active or if no callback is provided.
          onPressed: !isActive || onBack == null ? null : () => onBack?.call(),
        ),
        // Spacer between buttons.
        SizedBox(width: Dimens.lineWidth.w),
        // Next button.
        IconButtonWidget(
          // The asset changes based on whether the button is active and the callback is provided.
          assetName: isActive && onNext != null
              ? Assets.next
              : Assets.nextInActive,
          // The button is disabled if not active or if no callback is provided.
          onPressed: !isActive || onNext == null ? null : () => onNext?.call(),
        ),
        // Spacer before the microphone.
        SizedBox(width: Dimens.xxl.w),
        // Microphone widget.
        MicrophoneWidget(
          level: level,
          // The background color changes based on whether voice input is active.
          backgroundColor: isVoice ? AppColors.buttonColor : AppColors.white,
          // The icon changes based on whether voice input is active.
          icon: isVoice ? Assets.microphone : Assets.mic,
          onPressed: onMic,
        ),
        // Spacer to provide some padding on the right.
        SizedBox(width: Dimens.lg.w),
      ],
    );
  }
}
