import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// Widget shown when the user is ready to start using Sona after onboarding.
/// Displays a welcome message and a continue button.
class SonaReadyWidget extends BasePage {
  const SonaReadyWidget({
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
            margin: EdgeInsets.only(bottom: Dimens.lineHeight80.h),
            child: _buildContent(context),
          ),
        ),
        _buildButtons(context),
      ],
    );
  }

  /// Builds the welcome content.
  Widget _buildContent(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TypographyText.heading1(
          L10n.of(context)!.sonaReady,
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
                  L10n.of(context)!.sonaReadyTitle,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: Dimens.lineHeight23.h),
                TypographyText.bodyMedium(
                  L10n.of(context)!.sonaReadySubtitle,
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
          title: L10n.of(context)!.onboardingContinue,
          onPressed: handleContinue,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
