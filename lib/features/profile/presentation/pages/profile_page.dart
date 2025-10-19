import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/presentation/widgets/loading_overlay.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';

class ProfilePage extends BasePage {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Clean up loading overlay state when widget is disposed
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!context.mounted) {
        LoadingOverlayManager.cleanup(context);
      }
    });
    final l10n = L10n.of(context)!;
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        // Show loading overlay when delete account is in progress
        if (state.isDeleteAccountLoading || state.isLogoutLoading) {
          // Only show if not already showing
          if (!context.isLoadingOverlayShown) {
            context.showLoadingOverlay();
          }
        } else {
          // Hide loading overlay when delete account is complete or failed
          // Only hide if currently showing
          if (context.isLoadingOverlayShown) {
            context.hideLoadingOverlay();
          }
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: AppColors.white,
          foregroundColor: AppColors.textPrimary,
          title: TypographyText(
            l10n.profile,
          ),
          centerTitle: true,
        ),
        body: BlocBuilder<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state.isAuth && state.profile != null) {
              return _buildProfileContent(context, state.profile!);
            }
            return const Center(
              child: CircularProgressIndicator(),
            );
          },
        ),
      ),
    );
  }

  Widget _buildProfileContent(BuildContext context, UserEntity profile) {
    return SingleChildScrollView(
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(Dimens.lg.w),
          child: Column(
            children: [
              // Avatar Section
              _buildAvatarSection(context, profile),
              SizedBox(height: Dimens.xl.h),

              // Profile Information Section
              _buildProfileInfoSection(context, profile),
              SizedBox(height: Dimens.xl.h),

              // Birthday Section
              _buildBirthdaySection(context),
              SizedBox(height: Dimens.xl.h),

              // Action Buttons
              SafeArea(
                minimum: const EdgeInsets.only(bottom: 20),
                child: _buildActionButtons(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAvatarSection(BuildContext context, UserEntity profile) {
    return CircleAvatar(
      radius: 56,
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

  Widget _buildProfileInfoSection(BuildContext context, UserEntity profile) {
    final l10n = L10n.of(context)!;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.profileSectionBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Name
          Padding(
            padding: EdgeInsets.all(Dimens.lg.w),
            child: _buildProfileField(l10n.name, profile.name),
          ),

          // Divider
          const Divider(
            height: 0.75,
            thickness: 0,
            color: AppColors.borderColor,
            indent: 16,
            endIndent: 16,
          ),

          // Personality Type
          Padding(
            padding: EdgeInsets.all(Dimens.lg.w),
            child: _buildProfileField(
              l10n.personalityType,
              profile.preference?.roles.firstOrNull ?? l10n.notSet,
              emphasis: true,
            ),
          ),

          // Share QR Code Button (no divider above)
          Padding(
            padding: EdgeInsets.fromLTRB(
              Dimens.lg.w,
              0,
              Dimens.lg.w,
              Dimens.lg.w,
            ),
            child: _buildShareQRButton(context),
          ),

          // Divider
          const Divider(
            height: 0.75,
            thickness: 0,
            color: AppColors.borderColor,
            indent: 16,
            endIndent: 16,
          ),

          // Email
          Padding(
            padding: EdgeInsets.all(Dimens.lg.w),
            child: _buildProfileField(l10n.email, profile.email),
          ),

          // Divider
          const Divider(
            height: 0.75,
            thickness: 0,
            color: AppColors.borderColor,
            indent: 16,
            endIndent: 16,
          ),

          // Password
          Padding(
            padding: EdgeInsets.all(Dimens.lg.w),
            child: _buildProfileField(l10n.password, '••••••••'),
          ),
        ],
      ),
    );
  }

  Widget _buildBirthdaySection(BuildContext context) {
    final l10n = L10n.of(context)!;
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppColors.profileSectionBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: EdgeInsets.all(Dimens.lg.w),
        child: _buildProfileField(
          l10n.birthday,
          '---- -- --', // TODO: Add birthday field
        ),
      ),
    );
  }

  Widget _buildProfileField(
    String label,
    String value, {
    Color? valueColor,
    bool emphasis = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TypographyText.profileSectionTitle(
          label,
          fontSize: 12.sp,
          color: AppColors.profileSectionTitle,
        ),
        SizedBox(height: 4.h),
        if (emphasis)
          TypographyText.profileRole(
            value,
            fontSize: 14.sp,
            color: AppColors.greenColor,
          )
        else
          TypographyText.profileItemText(
            value,
            color: valueColor ?? AppColors.textPrimary,
          ),
      ],
    );
  }

  Widget _buildShareQRButton(BuildContext context) {
    final l10n = L10n.of(context)!;
    return AppButton(
      title: l10n.shareQRCode,
      onPressed: () {
        context.push(AppRoutes.qrCode);
      },
      backgroundColor: AppColors.greenColor,
      textColor: AppColors.white,
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    final l10n = L10n.of(context)!;
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Column(
          children: [
            AppButton(
              title: l10n.logOut,
              isLoading: state.isLogoutLoading,
              onPressed: state.isLogoutLoading
                  ? null
                  : () {
                      context.read<AuthBloc>().add(AuthLogoutRequested());
                    },
            ),
            SizedBox(height: Dimens.md.h),
            AppButton(
              title: l10n.deleteAccount,
              isLoading: state.isDeleteAccountLoading,
              onPressed: state.isDeleteAccountLoading
                  ? null
                  : () {
                      _showDeleteAccountDialog(context);
                    },
              backgroundColor: AppColors.white,
              textColor: AppColors.textPrimary,
              borderColor: AppColors.borderColor,
            ),
          ],
        );
      },
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    final l10n = L10n.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.profileSectionBackground,
        title: TypographyText.heading2(
          l10n.deleteAccountTitle,
          color: AppColors.textPrimary,
        ),
        content: TypographyText.profileItemText(
          l10n.deleteAccountMessage,
          color: AppColors.profileSectionTitle,
        ),
        actions: [
          TextButton(
            onPressed: () => context.pop(),
            child: TypographyText.profileItemText(
              l10n.cancel,
              color: AppColors.profileSectionTitle,
            ),
          ),
          TextButton(
            onPressed: () {
              context.pop();
              context.read<AuthBloc>().add(AuthDeleteAccountRequested());
            },
            child: TypographyText.profileItemText(
              l10n.delete,
              color: AppColors.error,
            ),
          ),
        ],
      ),
    );
  }
}
