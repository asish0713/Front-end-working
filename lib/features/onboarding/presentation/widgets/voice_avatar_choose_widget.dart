import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/chip_entity.dart';

/// Widget for choosing a voice avatar during onboarding.
/// Displays a list of voice options, allows selection, and provides skip/continue actions.
class VoiceAvatarChooseWidget extends BasePage {
  const VoiceAvatarChooseWidget({
    required this.voiceList,
    required this.onContinue,
    required this.onSkip,
    super.key,
  });

  /// List of available voice avatars.
  final List<ChipEntity> voiceList;

  /// Callback when continue is pressed.
  final VoidCallback onContinue;

  /// Callback when skip is pressed.
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _VoiceAvatarChooseWidget(
      voiceList: voiceList,
      onContinue: onContinue,
      onSkip: onSkip,
    );
  }
}

/// Internal stateful widget for handling UI and selection logic.
class _VoiceAvatarChooseWidget extends StatefulWidget {
  const _VoiceAvatarChooseWidget({
    required this.voiceList,
    required this.onContinue,
    required this.onSkip,
  });

  final List<ChipEntity> voiceList;
  final VoidCallback onContinue;
  final VoidCallback onSkip;

  @override
  State<_VoiceAvatarChooseWidget> createState() =>
      _VoiceAvatarChooseWidgetState();
}

/// State class for [_VoiceAvatarChooseWidget].
/// Manages page view, selection, and button actions.
class _VoiceAvatarChooseWidgetState extends State<_VoiceAvatarChooseWidget> {
  /// Page controller for voice avatar cards.
  final PageController pageController = PageController(viewportFraction: 0.64);

  /// Current page index in the page view.
  int currentPage = 0;

  /// Currently selected voice index.
  int selectedIndex = 0;

  /// Local copy of voice list.
  late final List<ChipEntity> voiceList;

  @override
  void initState() {
    super.initState();
    init();
  }

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  /// Initializes the local voice list.
  void init() {
    voiceList = List<ChipEntity>.from(widget.voiceList);
  }

  /// Handles voice selection.
  void onSelected(int index) {
    setState(() {
      selectedIndex = index;
      currentPage = index;
    });
    goToPage(index);
  }

  /// Animates to the selected page.
  void goToPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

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
          margin: EdgeInsets.only(
            top: Dimens.lineHeight28.h,
            bottom: Dimens.lineHeight10.h,
          ),
          child: _buildContent(context),
        ),

        // Voice avatar cards and pager dots.
        Column(
          children: [
            SizedBox(
              height: Dimens.voiceCardHeight.h,
              child: PageView.builder(
                controller: pageController,
                onPageChanged: (index) => setState(() => currentPage = index),
                itemCount: voiceList.length,
                itemBuilder: (context, index) {
                  final voice = voiceList[index];
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => onSelected(index),
                    child: _buildCard(
                      title: voice.title,
                      subtitle: voice.value,
                      isSelected: selectedIndex == index,
                      isDefault: voice.id == 1,
                      isVoice: currentPage == index,
                    ),
                  );
                },
              ),
            ),
            Container(
              margin: EdgeInsets.only(top: Dimens.lg.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  voiceList.length,
                  (index) => Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: Dimens.xxs,
                      vertical: Dimens.xs,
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
          ],
        ),

        // Skip and continue buttons.
        _buildButtons(context),
      ],
    );
  }

  /// Builds a voice avatar card.
  Widget _buildCard({
    required String title,
    required String subtitle,
    bool isSelected = false,
    bool isVoice = false,
    bool isDefault = false,
  }) {
    return AnimatedContainer(
      height: Dimens.voiceCardHeight.h,
      duration: const Duration(milliseconds: 300),
      margin: EdgeInsets.symmetric(horizontal: Dimens.lineHeight.w),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2E2E2E) : const Color(0xFF191919),
        borderRadius: BorderRadius.circular(Dimens.borderRadius135),
        border: Border.all(
          color: isSelected ? AppColors.greenColor : Colors.transparent,
          width: Dimens.xxxs,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (isVoice)
            Image.asset(
              Assets.audio,
              width: Dimens.audioImageWidth.w,
              height: Dimens.audioImageWidth.w,
            )
          else
            const SvgImageWidget(assetName: Assets.audioRecord),
          SizedBox(height: Dimens.lineHeight28.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TypographyText(
                title,
                style: AppTypography.buttonTextPrimary.copyWith(
                  color: AppColors.textInverse,
                ),
              ),
              if (isDefault)
                TypographyText(
                  ' (${L10n.of(context)!.defaultValue})',
                  style: AppTypography.heading3Inverse.copyWith(),
                ),
            ],
          ),
          SizedBox(height: Dimens.xxs.h),
          TypographyText.bodySmall(
            subtitle,
            textAlign: TextAlign.center,
            color: AppColors.borderColor,
          ),
        ],
      ),
    );
  }

  /// Builds the title and subtitle content.
  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        TypographyText.heading3Inverse(
          L10n.of(context)!.voiceAvatarChooseTitle,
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
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
