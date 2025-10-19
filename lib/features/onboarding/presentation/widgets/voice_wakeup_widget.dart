import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';

/// Widget for setting up the voice wakeup phrase during onboarding.
/// Allows user to choose default or create a custom wakeup phrase.
class VoiceWakeupWidget extends BasePage {
  const VoiceWakeupWidget({
    required this.onContinue,
    required this.onCustomWakeup,
    super.key,
  });

  /// Callback when default wakeup is chosen.
  final VoidCallback onContinue;

  /// Callback when custom wakeup is chosen.
  final VoidCallback onCustomWakeup;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _QuestionListWidget(
      onContinue: onContinue,
      onCustomWakeup: onCustomWakeup,
    );
  }
}

/// Internal stateful widget for handling UI and button actions.
class _QuestionListWidget extends StatefulWidget {
  const _QuestionListWidget({
    required this.onContinue,
    required this.onCustomWakeup,
  });
  final VoidCallback onContinue;
  final VoidCallback onCustomWakeup;

  @override
  State<_QuestionListWidget> createState() => _QuestionListWidgetState();
}

/// State class for [_QuestionListWidget].
/// Manages continue/custom actions and UI layout.
class _QuestionListWidgetState extends State<_QuestionListWidget> {
  /// Handles continue button press.
  void onContinue() {
    widget.onContinue.call();
  }

  /// Handles custom wakeup button press.
  void onCustomWakeup() {
    widget.onCustomWakeup.call();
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
        Expanded(
          child: Container(
            margin: EdgeInsets.only(bottom: Dimens.xxxl.h),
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
          L10n.of(context)!.voiceSetupTitle,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.lineHeight19.h),
        Padding(
          padding: EdgeInsetsGeometry.symmetric(
            horizontal: Dimens.horizontalPadding43.w,
          ),
          child: Center(
            child: TypographyText.bodyMedium(
              L10n.of(context)!.voiceSetupSubTitle,
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ],
    );
  }

  /// Builds the default and custom wakeup buttons.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: Dimens.md.h),
        AppButton(
          title: L10n.of(context)!.heySona,
          onPressed: onContinue,
        ),
        SizedBox(height: Dimens.xs.h),
        AppButton(
          title: L10n.of(context)!.createCustom,
          onPressed: onCustomWakeup,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
