import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/app_button.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

class SideMenuWidget extends StatelessWidget {
  final ValueSetter<bool?>? onClose;

  static bool requestNewMessage = false;

  const SideMenuWidget({
    super.key,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: SizedBox(
        width: 320.w,
        height: double.infinity,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header - same style as AppBar
              Container(
                height: Dimens.toolbarHeight,
                padding: EdgeInsets.symmetric(horizontal: Dimens.lg.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Assets.images.chat.menuActive.svg(),
                      onPressed: () => onClose?.call(null),
                    ),
                    Assets.images.chat.sona.svg(),
                    SizedBox(width: 48.w), // Balance the layout
                  ],
                ),
              ),

              // Write New Message Button
              Padding(
                padding: EdgeInsets.only(
                  top: Dimens.lg.w,
                  left: Dimens.lg.w,
                  right: Dimens.lg.w,
                  bottom: 16,
                ),
                child: AppButton(
                  title: L10n.of(context)!.writeNewMessage,
                  onPressed: () {
                    _handleWriteNewMessage(context);
                  },
                  backgroundColor: AppColors.greenColor,
                  textColor: Colors.white,
                ),
              ),

              // Menu Items
              _buildMenuItem(context, L10n.of(context)!.dashboard, () {
                _handleDashboardNavigation(context);
              }),

              _buildMenuItem(context, L10n.of(context)!.settings, () {
                _handleSettingsNavigation(context);
              }),

              const Spacer(),

              // User Profile Section
              BlocBuilder<AuthBloc, AuthState>(
                builder: (context, state) {
                  if (state.isAuth && state.profile != null) {
                    final profile = state.profile!;
                    return InkWell(
                      onTap: () => _handleProfileNavigation(context),
                      child: Padding(
                        padding: EdgeInsets.all(Dimens.lg.w),
                        child: Row(
                          children: [
                            CircleAvatar(
                              radius: 24.w,
                              backgroundColor: Colors.grey[300],
                              backgroundImage:
                                  profile.picture != null &&
                                      profile.picture!.isNotEmpty
                                  ? NetworkImage(profile.picture!)
                                  : null,
                              child:
                                  profile.picture == null ||
                                      profile.picture!.isEmpty
                                  ? Icon(Icons.person, color: Colors.grey[600])
                                  : null,
                            ),
                            SizedBox(width: Dimens.md.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TypographyText.bodyMedium(profile.name),

                                  TypographyText.profileRole(
                                    profile.preference?.roles.firstOrNull ??
                                        profile.email,
                                    color: AppColors.greenColor,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  } else {
                    return Padding(
                      padding: EdgeInsets.all(Dimens.lg.w),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 24.w,
                            backgroundColor: Colors.grey[300],
                            child: Icon(Icons.person, color: Colors.grey[600]),
                          ),
                          SizedBox(width: Dimens.md.w),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TypographyText.bodyMedium('Guest User'),
                                TypographyText.bodySmall(
                                  'Not logged in',
                                  color: Colors.grey[600],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    String title,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: Dimens.lg.w, vertical: 12),
        child: TypographyText.bodyMedium(title, fontWeight: FontWeight.w600),
      ),
    );
  }

  void _handleWriteNewMessage(BuildContext context) {
    if (context.canPop()) {
      requestNewMessage = true;
      // pop to root
      Navigator.of(context).popUntil((context) => context.isFirst);
    } else {
      onClose?.call(true);
    }
  }

  Future<void> _handleDashboardNavigation(BuildContext context) async {
    final currentRoute = GoRouter.of(
      context,
    ).routerDelegate.currentConfiguration.uri.path;

    if (currentRoute == AppRoutes.dashboard) {
      // Đang ở Dashboard page → đóng sidebar (back)
      onClose?.call(null);
    } else {
      // Đang ở Chat page → đi tới Dashboard page
      onClose?.call(null);
      if (context.canPop()) {
        context.pop();
      }

      final result = await context.push(AppRoutes.dashboard);
      print('done dashboard: $result');
    }
  }

  Future<void> _handleSettingsNavigation(BuildContext context) async {
    final currentRoute = GoRouter.of(
      context,
    ).routerDelegate.currentConfiguration.uri.path;

    if (currentRoute == AppRoutes.profileSettings) {
      // Đang ở Profile Settings page → đóng sidebar (back)
      onClose?.call(null);
    } else {
      // Đang ở page khác → đi tới Profile Settings page
      onClose?.call(null);
      if (context.canPop()) {
        context.pop();
      }
      final result = await context.push(AppRoutes.profileSettings);
      print('done settings:  $result');
    }
  }

  void _handleProfileNavigation(BuildContext context) {
    final currentRoute = GoRouter.of(
      context,
    ).routerDelegate.currentConfiguration.uri.path;

    if (currentRoute == AppRoutes.profile) {
      // Đang ở Profile page → đóng sidebar (back)
      onClose?.call(null);
    } else {
      // Đang ở page khác → đi tới Profile page
      onClose?.call(null);

      context.push(AppRoutes.profile);
    }
  }
}
