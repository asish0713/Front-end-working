import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// Widget for reviewing the selected voice avatar during onboarding.
/// Displays the chosen voice, a command hint, and provides skip/continue actions.
class VoiceAvatarReviewWidget extends BasePage {
  const VoiceAvatarReviewWidget({
    required this.name,
    required this.onContinue,
    required this.onSkip,
    super.key,
  });

  /// Name of the selected voice avatar.
  final String name;

  /// Callback when continue is pressed.
  final VoidCallback onContinue;

  /// Callback when skip is pressed.
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _VoiceAvatarReviewWidget(
      name: name,
      onContinue: onContinue,
      onSkip: onSkip,
    );
  }
}

/// Internal stateful widget for handling UI and button actions.
class _VoiceAvatarReviewWidget extends StatefulWidget {
  const _VoiceAvatarReviewWidget({
    required this.name,
    required this.onContinue,
    required this.onSkip,
  });
  final String name;
  final VoidCallback onContinue;
  final VoidCallback onSkip;

  @override
  State<_VoiceAvatarReviewWidget> createState() =>
      _VoiceAvatarReviewWidgetState();
}

/// State class for [_VoiceAvatarReviewWidget].
/// Manages continue/skip actions and UI layout.
class _VoiceAvatarReviewWidgetState extends State<_VoiceAvatarReviewWidget> {
  /// Handles continue button press.
  void onContinue() {
    widget.onContinue.call();
  }

  /// Handles skip button press.
  void onSkip() {
    widget.onSkip.call();
  }

  @override
  Widget build(BuildContext context) {
    // Ensures content is displayed within safe area.
    return SafeArea(child: _buildBody());
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          margin: EdgeInsets.only(top: Dimens.lineHeight28.h),
          child: _buildContent(context),
        ),

        // Voice Card
        Container(
          width: Dimens.voiceCardWidth.w,
          height: Dimens.voiceCardHeight.h,
          padding: const EdgeInsets.symmetric(
            horizontal: Dimens.horizontalPadding20,
          ),
          margin: EdgeInsets.only(bottom: Dimens.xl.h),
          decoration: BoxDecoration(
            color: const Color(0xFF2E2E2E),
            borderRadius: BorderRadius.circular(Dimens.borderRadius135),
            border: Border.all(color: AppColors.greenColor, width: Dimens.xxxs),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                Assets.audio,
                width: Dimens.audioImageWidth.w,
                height: Dimens.audioImageWidth.w,
              ),
              SizedBox(height: Dimens.lineHeight28.h),
              TypographyText(
                widget.name,
                style: AppTypography.buttonTextPrimary.copyWith(
                  color: AppColors.textInverse,
                ),
              ),
              SizedBox(height: Dimens.xxs.h),
              TypographyText.bodySmall(
                L10n.of(context)!.voiceAvatarReviewCommand,
                textAlign: TextAlign.center,
                color: AppColors.borderColor,
              ),
            ],
          ),
        ),

        _buildButtons(context),
      ],
    );
  }

  /// Builds the title and subtitle content.
  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        TypographyText.heading3Inverse(
          L10n.of(context)!.voiceAvatarReviewTitle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.xxss.h),
        TypographyText.bodySmall(
          L10n.of(context)!.voiceAvatarReviewSubtitle,
          textAlign: TextAlign.center,
          color: AppColors.borderColor,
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
          color: AppColors.textInverse,
        ),
        SizedBox(height: Dimens.xxxxxll.h),
        AppButton(
          title: L10n.of(context)!.onboardingContinue,
          onPressed: onContinue,
          backgroundColor: AppColors.greenColor,
        ),
        SizedBox(height: Dimens.xxxs.h),
      ],
    );
  }
}
