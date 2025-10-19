import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/core/utils/permission_utils.dart';

/// Widget for training Sona's voice recognition during onboarding.
/// Guides the user through a series of voice prompts and provides a continue button.
class VoiceTrainSonaWidget extends BasePage {
  const VoiceTrainSonaWidget({
    required this.name,
    required this.onContinue,
    this.list = const [],
    super.key,
  });

  /// Name to use in voice prompts.
  final String name;

  /// List of custom prompts (unused, see Mocks.trainQuestions).
  final List<String> list;

  /// Callback when continue is pressed.
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _VoiceTrainSonaWidget(
      name: name,
      onContinue: onContinue,
      list: list,
    );
  }
}

/// Internal stateful widget for handling UI, paging, and permission logic.
class _VoiceTrainSonaWidget extends StatefulWidget {
  const _VoiceTrainSonaWidget({
    required this.name,
    required this.onContinue,
    required this.list,
  });
  final String name;
  final List<String> list;
  final VoidCallback onContinue;

  @override
  State<_VoiceTrainSonaWidget> createState() => _VoiceTrainSonaWidgetState();
}

/// State class for [_VoiceTrainSonaWidget].
/// Manages page view, microphone permission, and continue action.
class _VoiceTrainSonaWidgetState extends State<_VoiceTrainSonaWidget> {
  /// Page controller for voice training prompts.
  final PageController pageController = PageController();

  /// Current page index in the page view.
  int currentPage = 0;

  @override
  void initState() {
    // Request microphone permission on init.
    PermissionUtils.checkAndRequestMicrophonePermission();
    super.initState();
  }

  /// Handles continue button press.
  void onContinue() {
    widget.onContinue.call();
  }

  @override
  Widget build(BuildContext context) {
    // Ensures content is displayed within safe area.
    return SafeArea(child: _buildBody());
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    return Column(
      children: [
        SizedBox(height: Dimens.voiceTrainHeaderHeight.h),
        Expanded(
          child: Column(
            children: [
              Expanded(
                flex: context.isUnfolded ? 6 : 2,
                child: PageView.builder(
                  controller: pageController,
                  onPageChanged: (index) => setState(() => currentPage = index),
                  itemCount: Mocks.trainQuestions.length,
                  itemBuilder: (context, index) {
                    return Container(
                      margin: EdgeInsets.only(
                        left: Dimens.padding.w,
                        right: Dimens.padding.w,
                      ),
                      child: Column(
                        children: [
                          TypographyText.heading3Inverse(
                            L10n.of(context)!.say,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: Dimens.lineHeight26.h),
                          Flexible(
                            child: TypographyText(
                              '“${L10n.of(context)!.hey} ${widget.name},\n${Mocks.trainQuestions[index]}”',
                              style: AppTypography.heading1Inverse.copyWith(
                                fontSize: Dimens.textFontSize30.sp,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          SizedBox(height: Dimens.xxxl.h),
                          const SvgImageWidget(assetName: Assets.voiceSona),
                        ],
                      ),
                    );
                  },
                ),
              ),

              /// Dots indicator placed right below text
              Flexible(
                child: Align(
                  alignment: const Alignment(-1.5, -1.5),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      Mocks.trainQuestions.length,
                      (index) => Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: Dimens.xxs.w,
                          vertical: Dimens.xs.h,
                        ),
                        width: Dimens.dotWidth.w,
                        height: Dimens.dotWidth.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: currentPage == index
                              ? AppColors.textInverse
                              : const Color(0x66FFFFFF),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Continue button.
        _buildButtons(context),
      ],
    );
  }

  /// Builds the continue button.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: Dimens.md.h),
        AppButton(
          title: L10n.of(context)!.onboardingContinue,
          onPressed: onContinue,
          backgroundColor: AppColors.greenColor,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
