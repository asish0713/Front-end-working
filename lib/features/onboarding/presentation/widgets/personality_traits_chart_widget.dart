import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/chat/presentation/widgets/loading_dots.dart';
import 'package:sona_mobile/features/onboarding/presentation/bloc/onboarding_bloc.dart';

/// Widget that displays the personality traits chart during onboarding.
/// It shows the user's personality analysis, chart image, and provides
/// buttons to edit traits or continue.
class PersonalityTraitsChartWidget extends BasePage {
  const PersonalityTraitsChartWidget({
    required this.onPersonalityTraits,
    required this.onContinue,
    super.key,
  });

  /// Callback for editing personality traits.
  final VoidCallback onPersonalityTraits;

  /// Callback for continuing to the next step.
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    // Delegates to the stateful widget for UI and logic.
    return _PersonalityTraitsChartWidget(
      onPersonalityTraits: onPersonalityTraits,
      onContinue: onContinue,
    );
  }
}

/// Internal stateful widget for handling UI and state.
class _PersonalityTraitsChartWidget extends StatefulWidget {
  const _PersonalityTraitsChartWidget({
    required this.onPersonalityTraits,
    required this.onContinue,
  });

  final VoidCallback onPersonalityTraits;
  final VoidCallback onContinue;

  @override
  State<_PersonalityTraitsChartWidget> createState() =>
      _PersonalityTraitsChartWidgetState();
}

/// State class for [_PersonalityTraitsChartWidget].
class _PersonalityTraitsChartWidgetState
    extends State<_PersonalityTraitsChartWidget> {
  /// Loads cached onboarding data from shared preferences.
  /// If no data or onboarding step is 0, triggers edit callback.
  Future<void> loadCached() async {
    final json =
        await BaseInjection.get<SharedPreferencesHelper>().onboardingData;
    if (json == null && mounted) {
      onPersonalityTraitsEdit(context);
      return;
    }

    if (json != null) {
      final restored = OnboardingState.fromJson(
        jsonDecode(json) as Map<String, dynamic>,
      );
      if (restored.currentStep == 0 && mounted) {
        onPersonalityTraitsEdit(context);
      }
    }
  }

  /// Handles continue button press.
  void onContinue(BuildContext context) {
    widget.onContinue();
  }

  /// Handles edit traits button press.
  void onPersonalityTraitsEdit(BuildContext context) {
    widget.onPersonalityTraits();
  }

  @override
  Widget build(BuildContext context) {
    // Ensures content is displayed within safe area.
    return SafeArea(child: _buildBody());
  }

  /// Builds the main body of the widget.
  Widget _buildBody() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        // Show loading indicator while profile is loading.
        if (state.isProfileLoading) {
          return const Stack(
            children: [
              Positioned.fill(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      LoadingDots(
                        color: AppColors.greenColor,
                        size: 8,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        }

        // If not loading and no analysis, try to load cached data.
        if (!state.isProfileLoading && state.personalityAnalysis == null) {
          loadCached();
        }

        // Main content layout: description, chart, and buttons.
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              margin: EdgeInsets.only(
                top: Dimens.lineHeight42.h,
                left: Dimens.xxl.w,
                right: Dimens.xxl.w,
              ),
              child: _buildContent(context),
            ),

            // Chart image or fallback SVG.
            BlocBuilder<AuthBloc, AuthState>(
              builder: (BuildContext context, state) {
                return state.personalityImage != null
                    ? Image.network(
                        state.personalityImage!,
                        width: Dimens.chartWidth.h,
                        height: Dimens.chartHeight.h,
                      )
                    : const SvgImageWidget(assetName: Assets.chart);
              },
            ),

            // Action buttons.
            _buildButtons(context),
          ],
        );
      },
    );
  }

  /// Builds the personality description text.
  Widget _buildContent(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            text:
                '${state.personalityUserName != null ? state.personalityUserName! : state.userName} ',
            style: AppTypography.traitTitle,
            children: [
              TextSpan(
                text: state.personalityContent != null
                    ? state.personalityContent!
                    : context.language.personalityTraitsChartContent,
                style: AppTypography.traitHeading,
              ),
            ],
          ),
        );
      },
    );
  }

  /// Builds the edit and continue buttons.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: Dimens.xs.h),
        AppButton(
          title: L10n.of(context)!.personalityTraitsEdit,
          onPressed: () => onPersonalityTraitsEdit(context),
        ),
        SizedBox(height: Dimens.xs.h),
        AppButton(
          title: L10n.of(context)!.personalityTraitsThisMe,
          onPressed: () => onContinue(context),
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}
