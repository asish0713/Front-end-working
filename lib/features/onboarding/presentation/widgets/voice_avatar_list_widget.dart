import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/communication_app.dart';

/// Widget for choosing a voice avatar (communication app) during onboarding.
/// Displays a grid of avatars, allows selection, and provides skip/continue actions.
class VoiceAvatarListWidget extends BasePage {
  const VoiceAvatarListWidget({
    required this.onContinue,
    required this.onSkip,
    this.list = const [],
    super.key,
  });

  /// List of available communication app avatars.
  final List<CommunicationApp> list;

  /// Callback when continue is pressed, returns selected avatar name.
  final ValueChanged<String> onContinue;

  /// Callback when skip is pressed.
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    // Delegates to stateful widget for UI and logic.
    return _VoiceAvatarListWidget(
      onContinue: onContinue,
      list: list,
      onSkip: onSkip,
    );
  }
}

/// Internal stateful widget for handling UI and selection logic.
class _VoiceAvatarListWidget extends StatefulWidget {
  const _VoiceAvatarListWidget({
    required this.onContinue,
    required this.list,
    required this.onSkip,
  });

  final List<CommunicationApp> list;
  final ValueChanged<String> onContinue;
  final VoidCallback onSkip;

  @override
  State<_VoiceAvatarListWidget> createState() => _VoiceAvatarListWidgetState();
}

/// State class for [_VoiceAvatarListWidget].
/// Manages avatar selection, grid view, and button actions.
class _VoiceAvatarListWidgetState extends State<_VoiceAvatarListWidget> {
  /// Local copy of avatars.
  late final List<CommunicationApp> avatars;

  /// Currently selected avatar index.
  int? selectedIndex;

  /// Checks if an avatar is selected.
  bool get isContinue => selectedIndex != null;

  @override
  void initState() {
    super.initState();
    init();
  }

  /// Initializes the avatars list from mocks.
  void init() {
    avatars = List<CommunicationApp>.from(Mocks.avatars);
  }

  /// Handles continue button press.
  void onContinue() {
    if (!isContinue) return;

    // Callback data to API
    widget.onContinue(avatars[selectedIndex!].name);
  }

  /// Handles skip button press.
  void onSkip() {
    widget.onSkip.call();
  }

  /// Handles avatar selection.
  void onSelected(int index) {
    setState(() {
      selectedIndex = index;
    });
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
          margin: EdgeInsets.only(top: Dimens.lineHeight34.h),
          child: _buildContent(context),
        ),

        SizedBox(height: Dimens.xxxxxl.h),

        // Grid of avatar icons and labels.
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: Dimens.lineHeight35.w),
            itemCount: avatars.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.6,
              crossAxisSpacing: Dimens.lineHeight25.h,
              mainAxisSpacing: Dimens.xxs.w,
            ),
            itemBuilder: (context, index) {
              final avatar = avatars[index];
              final isSelected = selectedIndex == index;
              return GestureDetector(
                key: ObjectKey(avatar),
                onTap: () => onSelected(index),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Opacity(
                      opacity: isSelected || selectedIndex == null ? 1 : 0.3,
                      child: Container(
                        width: Dimens.avatarWidth.w,
                        height: Dimens.avatarHeight.w,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFD9D9D9),
                          border: isSelected ? Border.all(width: 3) : null,
                        ),
                        child: avatar.icon != null
                            ? SvgImageWidget(assetName: avatar.icon!)
                            : const Offstage(),
                      ),
                    ),
                    SizedBox(height: Dimens.xxss.h),

                    Expanded(
                      child: TypographyText.subtitleSmall(
                        avatar.label ?? avatar.name,
                        textAlign: TextAlign.center,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              );
            },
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
          L10n.of(context)!.voiceAvatarList,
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
          backgroundColor: isContinue
              ? AppColors.textPrimary
              : AppColors.buttonGreyColor,
          textColor: isContinue
              ? AppColors.textInverse
              : AppColors.textGreyColor,
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
