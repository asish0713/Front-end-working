import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:share_plus/share_plus.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/profile/core/constants/profile_constants.dart';
import 'package:sona_mobile/features/qr_scanner/presentation/pages/qr_scanner_page.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

class QRCodePage extends BasePage {
  const QRCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = L10n.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: TypographyText(
          l10n.qrCode,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: Assets.images.onboarding.share.svg(
              colorFilter: const ColorFilter.mode(
                AppColors.textPrimary,
                BlendMode.srcIn,
              ),
            ),
            onPressed: () {
              final profile = context.read<AuthBloc>().state.profile;
              if (profile != null) {
                shareReferralCode(context, profile);
              }
            },
          ),
        ],
      ),
      bottomNavigationBar: _buildScanContactButton(context),

      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state.isAuth && state.profile != null) {
            return _buildQRCodeContent(context, state.profile!);
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }

  Widget _buildQRCodeContent(BuildContext context, UserEntity profile) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // Main content section with avatar and QR code
          _buildMainSection(context, profile),

          // Description section
          _buildDescriptionSection(context),

          // Scan contact button
        ],
      ),
    );
  }

  Widget _buildMainSection(BuildContext context, UserEntity profile) {
    final avatarSize = ProfileConstants.avatarSize;
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(Dimens.lg.w) + EdgeInsets.only(top: avatarSize),

      decoration: BoxDecoration(
        color: AppColors.profileSectionBackground,
        borderRadius: BorderRadius.circular(Dimens.md),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.topCenter,
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: Dimens.lg.w, // Space for avatar offset
              left: Dimens.lg.w,
              right: Dimens.lg.w,
              bottom: Dimens.lg.w,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: avatarSize), // Additional space for avatar
                // Username
                SizedBox(height: Dimens.xs.h),
                TypographyText.heading2(
                  profile.name,
                  color: AppColors.textPrimary,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: Dimens.xxs.h),

                // Role
                TypographyText.profileRole(
                  profile.preference?.roles.firstOrNull ?? 'Si Personality',
                  fontSize: 14.sp,
                  color: AppColors.greenColor,
                ),
                SizedBox(height: Dimens.xl.h),

                // QR Code
                Container(
                  width: 165.w,
                  height: 165.w,
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(Dimens.xs),
                  ),
                  child: QrImageView(
                    data: profile.deeplink,
                    version: QrVersions.auto,
                    size: 165.w,
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.textPrimary,
                  ),
                ),
                SizedBox(height: Dimens.xl.h),
              ],
            ),
          ),

          // Avatar positioned at 50% offset from top
          Positioned(
            top:
                -avatarSize / 1.2, // Half of avatar radius to create 50% offset
            left: 0,
            right: 0,
            child: Center(
              child: _buildAvatar(profile),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvatar(UserEntity profile) {
    return CircleAvatar(
      radius: ProfileConstants.avatarSize,
      backgroundColor: Colors.grey[300],
      backgroundImage: profile.picture != null && profile.picture!.isNotEmpty
          ? NetworkImage(profile.picture!)
          : null,
      child: profile.picture == null || profile.picture!.isEmpty
          ? Icon(
              Icons.person,
              color: Colors.grey[600],
              size: 56.w,
            )
          : null,
    );
  }

  Widget _buildDescriptionSection(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimens.lg.w),
      child: Column(
        children: [
          TypographyText.bodySmall(
            context.language.qrCodeDescription,
            textAlign: TextAlign.center,
            color: AppColors.profileSectionTitle,
          ),

          // Description text
          SizedBox(height: Dimens.xl.h),
        ],
      ),
    );
  }

  Widget _buildScanContactButton(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        SafeArea(
          minimum: EdgeInsets.all(Dimens.lg.w),
          child: AppButton(
            title: context.language.scanContact,
            onPressed: () async {
              final result = await navigateForResult(
                context,
                const QRScannerPage(),
              );
              if (result != null && context.mounted) {
                // Handle scanned result
                final uri = Uri.parse(result as String);
                final userId = uri.queryParameters['user_id'];
                await context.push(
                  '${AppRoutes.contact}?user_id=$userId&isConnected=false',
                );
              }
            },
          ),
        ),
      ],
    );
  }

  Future<void> shareReferralCode(
    BuildContext context,
    UserEntity profile,
  ) async {
    await SharePlus.instance.share(
      ShareParams(
        uri: Uri.parse(profile.deeplink),
        title: context.language.shareTitle,
      ),
    );
  }
}
