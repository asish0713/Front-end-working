import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/constants.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/communication_app.dart';

/// Widget for selecting communication platforms during onboarding.
/// Displays a grid of available apps and allows the user to select up to 3.
/// Shows continue button when selection is valid.
class CommunicatePlatformsWidget extends BasePage {
  const CommunicatePlatformsWidget({
    required this.onContinue,
    this.list = const [],
    super.key,
  });

  /// List of communication apps to display as selected.
  final List<CommunicationApp> list;

  /// Callback when user presses continue with selected apps.
  final ValueChanged<List<CommunicationApp>> onContinue;

  @override
  Widget build(BuildContext context) {
    return _CommunicatePlatformsWidget(onContinue: onContinue, list: list);
  }
}

/// Internal stateful widget for managing app selection logic.
class _CommunicatePlatformsWidget extends StatefulWidget {
  const _CommunicatePlatformsWidget({
    required this.onContinue,
    required this.list,
  });

  /// List of communication apps to display as selected.
  final List<CommunicationApp> list;

  /// Callback when user presses continue with selected apps.
  final ValueChanged<List<CommunicationApp>> onContinue;

  @override
  State<_CommunicatePlatformsWidget> createState() =>
      _CommunicatePlatformsWidgetState();
}

/// State class for [_CommunicatePlatformsWidget].
/// Handles selection logic and UI updates.
class _CommunicatePlatformsWidgetState
    extends State<_CommunicatePlatformsWidget> {
  /// List of all available communication apps.
  late final List<CommunicationApp> apps;

  /// Returns the list of currently selected apps.
  List<CommunicationApp> get selectedApps =>
      apps.where((r) => r.isSelected).toList();

  /// Returns true if continue button should be enabled.
  bool get isContinue => selectedApps.isNotEmpty && selectedApps.length < 4;

  @override
  void initState() {
    initAppList();
    super.initState();
  }

  /// Initializes the app list and applies selection from widget.list.
  void initAppList() {
    apps = Mocks.apps
        .map((e) => CommunicationApp.fromJson(e.toJson()))
        .toList();
    for (final app in widget.list) {
      final idx = apps.indexWhere((r) => r.name == app.name);
      if (idx > -1) {
        apps[idx].isSelected = app.isSelected;
      }
    }
  }

  /// Handles continue button press.
  void onContinue() {
    if (!isContinue) return;

    // Callback data to API
    widget.onContinue(apps.where((r) => r.isSelected).toList());
  }

  /// Handles app selection and enforces max selection limit.
  void onSelected(CommunicationApp app) {
    if (selectedApps.length == 3) {
      if (app.isSelected) {
        // Allow to unselect
        setState(() {
          app.isSelected = false;
        });
      }
      return;
    }

    setState(() {
      app.isSelected = !app.isSelected;
    });
  }

  @override
  Widget build(BuildContext context) {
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

        SizedBox(height: Dimens.lineHeight62.h),

        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.symmetric(horizontal: Dimens.padding.w),
            itemCount: apps.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              childAspectRatio: 0.75,
              crossAxisSpacing: Dimens.padding.h,
              mainAxisSpacing: Dimens.padding.w,
            ),
            itemBuilder: (context, index) {
              final app = apps[index];
              return GestureDetector(
                onTap: () => onSelected(app),
                behavior: HitTestBehavior.opaque,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: app.isSelected
                            ? Border.all(
                                width: 3,
                                strokeAlign: BorderSide.strokeAlignOutside,
                              )
                            : null,
                      ),
                      child: SvgImageWidget(assetName: app.icon!),
                    ),

                    SizedBox(height: Dimens.xxss.h),

                    Expanded(
                      child: TypographyText.subtitleSmall(
                        app.label ?? app.name,
                        textAlign: TextAlign.center,
                        fontWeight: app.isSelected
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

        _buildButtons(context),
      ],
    );
  }

  /// Builds the content section above the grid.
  Widget _buildContent(BuildContext context) {
    return Column(
      children: [
        TypographyText.heading3(
          context.language.communicate,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.xxss.h),
        TypographyText.bodySmall(
          context.language.communicateSubTitle,
          textAlign: TextAlign.center,
          color: AppColors.greyColor,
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