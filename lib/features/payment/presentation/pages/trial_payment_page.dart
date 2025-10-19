import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/playground_page.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/core/utils/toast_utils.dart';

/// Page shown for trial payment onboarding.
/// Displays trial info, policy links, and a button to get started.
class TrialPaymentPage extends BasePage {
  const TrialPaymentPage({super.key});

  /// Navigates to the "You're In" completion screen when Get Started is pressed.
  void onGetStarted(BuildContext context) {
    context.go(AppRoutes.onboarding);
  }

  @override
  Widget build(BuildContext context) {
    // Trigger initial status check when page loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ToastUtils.init(context);
    });

    return PlaygroundPage(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: Dimens.verticalPadding.h),
              child: _buildContent(context),
            ),
          ),
          Container(
            margin: EdgeInsets.only(bottom: context.bottom),
            child: _buildButtons(context),
          ),
        ],
      ),
      extendBodyBehindAppBar: false,
    );
  }

  /// Builds the main content: title, description, and learn more.
  Widget _buildContent(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TypographyText.heading1Inverse(
          L10n.of(context)!.trialPayment,
          textAlign: TextAlign.center,
        ),
        SizedBox(height: Dimens.lineHeight2.h),
        TypographyText.bodyMediumInverse(
          L10n.of(context)!.trialPaymentContent,
          textAlign: TextAlign.center,
        ),
        TypographyText.bodyMediumInverse(
          L10n.of(context)!.trialLearnMore,
          fontWeight: FontWeight.w500,
          color: AppColors.greenColor,
        ),
      ],
    );
  }

  /// Builds the Get Started button, policy text, and links.
  Widget _buildButtons(BuildContext context) {
    return Column(
      children: [
        AppButton(
          title: L10n.of(context)!.getStarted,
          onPressed: () => onGetStarted(context),
          backgroundColor: AppColors.greenColor,
        ),
        SizedBox(height: Dimens.xl.h),
        TypographyText.caption(
          L10n.of(context)!.trialPolicy,
          color: AppColors.textInverse,
          textAlign: TextAlign.center,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TypographyText.linkText(
              L10n.of(context)!.terms,
              color: AppColors.textInverse,
              decorationColor: AppColors.textInverse,
            ),
            SizedBox(width: Dimens.xxs.w),
            TypographyText.caption(
              L10n.of(context)!.and,
              color: AppColors.textInverse,
            ),
            SizedBox(width: Dimens.xxs.w),
            TypographyText.linkText(
              L10n.of(context)!.policy,
              color: AppColors.textInverse,
              decorationColor: AppColors.textInverse,
            ),
          ],
        ),
        SizedBox(height: Dimens.xxss.h),
      ],
    );
  }
}