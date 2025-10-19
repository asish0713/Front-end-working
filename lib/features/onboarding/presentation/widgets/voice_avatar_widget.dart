import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// Widget for introducing the voice avatar feature during onboarding.
/// Displays a title, description, and a button to continue.
class VoiceAvatarWidget extends BasePage {
  const VoiceAvatarWidget({
    required this.onContinue,
    super.key,
  });

  /// Callback when the continue button is pressed.
  final VoidCallback onContinue;

  /// Handles continue button press.
  void handleContinue() {
    onContinue.call();
  }

  @override
  Widget build(BuildContext context) {
    // Ensures content is displayed within safe area.
    return SafeArea(child: _buildBody(context));
  }

  /// Builds the main body of the widget.
  Widget _buildBody(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: Container(
            margin: EdgeInsets.only(bottom: Dimens.xxxxxll.h),
            child: _buildContent(context),
          ),
        ),
        _buildButtons(context),
      ],
    );
  }

  /// Builds the title and description content.
  Widget _buildContent(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TypographyText.heading1(
          L10n.of(context)!.voiceAvatar,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.lineHeight19.h),
        Padding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: Dimens.horizontalPadding43.w,
          ),
          child: Center(
            child: Column(
              children: [
                TypographyText.bodyMedium(
                  L10n.of(context)!.voiceAvatarTitle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: Dimens.lineHeight23.h),
                TypographyText.bodyMedium(
                  L10n.of(context)!.voiceAvatarSubtitle,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the continue button.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        AppButton(
          title: L10n.of(context)!.voiceAvatarAction,
          onPressed: handleContinue,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
