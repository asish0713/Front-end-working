import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/config/app_router.dart';
import 'package:sona_mobile/core/constants/colors.dart';

import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/mixins/side_menu_mixin.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/profile/core/constants/profile_constants.dart';
import 'package:sona_mobile/features/profile/core/factories/overview_section_factory.dart';
import 'package:sona_mobile/features/profile/core/interfaces/overview_page_handlers.dart';
import 'package:sona_mobile/features/profile/domain/entities/overview_section_entity.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/profile_state.dart';
import 'package:sona_mobile/features/profile/presentation/pages/support_page.dart';
import 'package:sona_mobile/features/profile/presentation/pages/write_review_page.dart';
import 'package:sona_mobile/gen/assets.gen.dart';

class OverviewPage extends StatefulWidget {
  const OverviewPage({super.key});

  @override
  State<OverviewPage> createState() => _OverviewPageState();
}

class _OverviewPageState extends State<OverviewPage> with SideMenuMixin {
  @override
  void toggleSideMenu({bool? newMessage}) {
    super.toggleSideMenu();
    if (isMenuOpen) {
      DeviceUtils.hideKeyboard(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return buildScaffoldWithSideMenu(
      backgroundColor: Colors.white,
      body: const _OverviewPageBody(),
    );
  }
}

class _OverviewPageBody extends BasePage implements OverviewPageHandlers {
  const _OverviewPageBody();

  @override
  Widget build(BuildContext context) {
    // Trigger profile loading from AuthBloc

    return BlocBuilder<AuthBloc, AuthState>(
      bloc: context.read<AuthBloc>()..add(AuthRefreshProfileRequested()),
      builder: (context, authState) {
        return BlocBuilder<ProfileBloc, dynamic>(
          bloc: context.read<ProfileBloc>()
            ..add(const LoadIncompletePersonasEvent()),
          builder: (context, profileState) {
            return RefreshIndicator(
              onRefresh: () async {
                // Refresh: Load from AuthBloc to get latest data
                context.read<AuthBloc>().add(AuthLoadProfileRequested());
                context.read<ProfileBloc>().add(
                  const LoadIncompletePersonasEvent(),
                );
              },
              child: SingleChildScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                child: _buildContent(context, authState, profileState),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context,
    AuthState authState,
    dynamic profileState,
  ) {
    // Enhanced loading strategy: cached-first with API sync

    if (authState.isProfileLoading && authState.profile == null) {
      // No cached data available, show skeleton
      return _buildSkeletonContent(context);
    }

    // Extract data from states
    var profile = authState.profile;
    int incompletePersonasCount = 0;

    if (profileState is ProfileLoaded) {
      // Use profile from AuthBloc if available, otherwise from ProfileBloc
      profile ??= profileState.profile!;
      incompletePersonasCount = profileState.incompletePersonasCount;
    } else if (profileState is ProfileLoading && profileState.profile != null) {
      // Show cached data while loading from API
      profile ??= profileState.profile!;
      incompletePersonasCount = profileState.incompletePersonasCount;
    } else if (profileState is ProfileInitial) {
      incompletePersonasCount = profileState.incompletePersonasCount;
    }

    // If still no profile data available, show skeleton
    if (profile == null) {
      return _buildSkeletonContent(context);
    }

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Title Settings
          TypographyText.profileTitle(
            L10n.of(context)!.settings,
          ),

          const SizedBox(height: 24),
          _buildAccountSubscriptionSection(context, profile),

          // Account & Subscription Section
          const SizedBox(height: 24),

          // Other Profile Sections
          ..._buildOtherProfileSections(context, incompletePersonasCount),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildSkeletonContent(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Settings Title
          TypographyText.profileTitle(L10n.of(context)!.settings),

          const SizedBox(height: 24),

          // Account & Subscription Section Skeleton
          _buildAccountSubscriptionSkeleton(context),

          const SizedBox(height: 24),

          // Other Profile Sections Skeleton
          ..._buildOtherProfileSectionsSkeleton(context),

          const SizedBox(height: 32),
        ],
      ),
    );
  }

  Widget _buildAccountSubscriptionSection(
    BuildContext context,
    UserEntity profile,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        TypographyText.profileSectionTitle(
          L10n.of(context)!.accountAndSubscription.toUpperCase(),
        ),

        const SizedBox(height: 12),

        // Section Container
        GestureDetector(
          onTap: () {
            context.push(AppRoutes.profile);
          },
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.profileSectionBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Account Info
                  Row(
                    children: [
                      // Avatar
                      CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.grey[300],
                        backgroundImage:
                            profile.picture != null &&
                                profile.picture!.isNotEmpty
                            ? NetworkImage(profile.picture!)
                            : null,
                        child:
                            profile.picture == null || profile.picture!.isEmpty
                            ? Icon(Icons.person, color: Colors.grey[600])
                            : null,
                      ),

                      const SizedBox(width: 12),

                      // Name & Email
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            TypographyText.profileUserName(
                              profile.name,
                            ),
                            if (profile.preference?.roles.firstOrNull != null)
                              TypographyText.profileRole(
                                profile.preference!.roles.firstOrNull!,
                                color: AppColors.greenColor,
                              ),
                          ],
                        ),
                      ),

                      // QR Code
                      GestureDetector(
                        onTap: () => _handleQRCodeTap(context),
                        child: Assets.images.chat.qrcode.image(
                          width: 28,
                          height: 28,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  // Divider
                  const Divider(
                    color: AppColors.borderColor,
                    thickness: 0,
                    height: 0.75,
                  ),

                  const SizedBox(height: 8),

                  // Subscription
                  GestureDetector(
                    onTap: () => _handleSubscriptionTap(context),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        TypographyText.profileItemText(
                          L10n.of(context)!.subscription,
                        ),
                        TypographyText.profileSubscriptionValue(
                          profile.subscription != null
                              ? _capitalizeFirst(profile.subscription!.status)
                              : 'Free',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _capitalizeFirst(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1).toLowerCase();
  }

  // Shimmer effect widget
  Widget _buildShimmerContainer({
    required double width,
    required double height,
    BorderRadius? borderRadius,
    BoxShape shape = BoxShape.rectangle,
  }) {
    return ShimmerWidget(
      width: width,
      height: height,
      borderRadius: borderRadius,
      shape: shape,
    );
  }

  List<Widget> _buildOtherProfileSections(
    BuildContext context,
    int incompletePersonasCount,
  ) {
    final sections = OverviewSectionFactory.createAllSections(
      context,
      incompletePersonasCount: incompletePersonasCount,
      handlers: this,
    );
    return sections
        .map((section) => _buildProfileSection(context, section))
        .toList();
  }

  Widget _buildProfileSection(
    BuildContext context,
    OverviewSectionEntity section,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        TypographyText.profileSectionTitle(
          section.title.toUpperCase(),
        ),

        const SizedBox(height: 12),

        // Section Items Container
        Container(
          decoration: BoxDecoration(
            color: AppColors.profileSectionBackground,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: section.items.asMap().entries.map((entry) {
              final index = entry.key;
              final item = entry.value;
              final isLast = index == section.items.length - 1;

              return Column(
                children: [
                  _buildProfileItem(context, item),
                  if (!isLast)
                    const Divider(
                      height: 0.75,
                      thickness: 0,
                      color: AppColors.borderColor,
                      indent: 16,
                      endIndent: 16,
                    ),
                ],
              );
            }).toList(),
          ),
        ),

        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildProfileItem(BuildContext context, OverviewItemEntity item) {
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: TypographyText.profileItemText(
                item.title,
              ),
            ),
            if (item.badgeCount != null && item.badgeCount! > 0)
              Container(
                width: ProfileConstants.badgeSize,
                height: ProfileConstants.badgeSize,
                decoration: const BoxDecoration(
                  color: AppColors.greenColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '${item.badgeCount}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountSubscriptionSkeleton(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.profileSectionBackground,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Section Title
            TypographyText.profileSectionTitle(
              L10n.of(context)!.accountAndSubscription.toUpperCase(),
            ),

            const SizedBox(height: 16),

            // Account Info Row Skeleton
            Row(
              children: [
                // Avatar Skeleton
                _buildShimmerContainer(
                  width: 48,
                  height: 48,
                  shape: BoxShape.circle,
                ),

                const SizedBox(width: 12),

                // User Info Skeleton
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name Skeleton
                      _buildShimmerContainer(
                        width: 120,
                        height: 16,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const SizedBox(height: 4),
                      // Email Skeleton
                      _buildShimmerContainer(
                        width: 180,
                        height: 14,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                ),

                // QR Code Skeleton
                _buildShimmerContainer(
                  width: 24,
                  height: 24,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Divider
            const Divider(
              color: AppColors.borderColor,
              thickness: 0.75,
            ),

            const SizedBox(height: 16),

            // Subscription Row Skeleton
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Subscription Label Skeleton
                _buildShimmerContainer(
                  width: 80,
                  height: 16,
                  borderRadius: BorderRadius.circular(4),
                ),
                // Subscription Value Skeleton
                _buildShimmerContainer(
                  width: 60,
                  height: 14,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildOtherProfileSectionsSkeleton(BuildContext context) {
    // Create skeleton for each section
    final sectionTitles = [
      L10n.of(context)!.personas,
      L10n.of(context)!.sonaVoice,
      L10n.of(context)!.connect,
      L10n.of(context)!.help,
    ];

    return sectionTitles
        .map((title) => _buildProfileSectionSkeleton(context, title))
        .toList();
  }

  Widget _buildProfileSectionSkeleton(BuildContext context, String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Title
        TypographyText.profileSectionTitle(title.toUpperCase()),

        const SizedBox(height: 12),

        // Section Container Skeleton
        Container(
          decoration: BoxDecoration(
            color: AppColors.profileSectionBackground,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            children: [
              // 2-3 skeleton items per section
              for (int i = 0; i < 2; i++) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      // Item title skeleton
                      _buildShimmerContainer(
                        width: 140 + (i * 20), // Vary width
                        height: 16,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      const Spacer(),
                      // Arrow skeleton
                      _buildShimmerContainer(
                        width: 16,
                        height: 16,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ],
                  ),
                ),
                if (i < 1) // Add divider except for last item
                  const Divider(
                    height: 1,
                    thickness: 0.75,
                    color: AppColors.borderColor,
                    indent: 16,
                    endIndent: 16,
                  ),
              ],
            ],
          ),
        ),

        const SizedBox(height: 24),
      ],
    );
  }

  // QR Code and Subscription handlers (not part of ProfilePageHandlers interface)
  void _handleQRCodeTap(BuildContext context) {
    // TODO: Implement QR code functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('QR Code feature coming soon')),
    );
  }

  void _handleSubscriptionTap(BuildContext context) {
    // TODO: Navigate to subscription page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Subscription page coming soon')),
    );
  }

  // ProfilePageHandlers implementation
  @override
  void handlePersonalityTraitsTap(BuildContext context) async {
    if (context.mounted) {
      context.read<AuthBloc>().add(
        const AuthPersonalityGetBehavioralTraitsRequested(),
      );
    }
    await context.push(AppRoutes.personalityTraits);
  }

  @override
  void handleIncompletePersonasTap(BuildContext context) async {
    await context.push(AppRoutes.incompletePersonas);
    // Refresh incomplete personas count when returning
    if (context.mounted) {
      context.read<ProfileBloc>().add(const LoadIncompletePersonasEvent());
    }
  }

  @override
  void handleDeletedPersonasTap(BuildContext context) async {
    await context.push(AppRoutes.deletedPersonas);
    // Refresh profile when returning
    if (context.mounted) {
      context.read<ProfileBloc>().add(const LoadIncompletePersonasEvent());
    }
  }

  @override
  void handleDeactivatedPersonasTap(BuildContext context) async {
    await context.push(AppRoutes.deactivatedPersonas);
    // Refresh profile when returning
    if (context.mounted) {
      context.read<ProfileBloc>().add(const LoadIncompletePersonasEvent());
    }
  }

  @override
  void handleVoiceAvatarTap(BuildContext context) {
    // TODO: Navigate to voice avatar page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Voice avatar page coming soon')),
    );
  }



  @override
  void handleInviteContactTap(BuildContext context) {
    // TODO: Navigate to invite contact page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Invite contact page coming soon')),
    );
  }

  @override
  void handleConnectedContactsTap(BuildContext context) {
    // TODO: Navigate to connected contacts page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Connected contacts page coming soon')),
    );
    // context.push(AppRoutes.connectedContacts);
  }

  @override
  void handleReferralsTap(BuildContext context) {
    context.push(AppRoutes.referral);
  }

  @override
  void handleInvitedReferralsTap(BuildContext context) {
    // TODO: Navigate to invited referrals page
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Invited referrals page coming soon')),
    );
  }

  @override
  void handleProvideFeedbackTap(BuildContext context) {
    showWriteReviewBottomSheet(context);
  }

  @override
  void handleSupportTap(BuildContext context) {
    navigateForResult(context, const SupportPage());
  }

  @override
  void handleAboutTap(BuildContext context) {
    context.push(AppRoutes.about);
  }
}

// Separate StatefulWidget for shimmer animation
class ShimmerWidget extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;
  final BoxShape shape;

  const ShimmerWidget({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius,
    this.shape = BoxShape.rectangle,
  });

  @override
  State<ShimmerWidget> createState() => _ShimmerWidgetState();
}

class _ShimmerWidgetState extends State<ShimmerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _shimmerController;
  late Animation<double> _shimmerAnimation;

  @override
  void initState() {
    super.initState();
    _shimmerController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _shimmerAnimation =
        Tween<double>(
          begin: -1.0,
          end: 1.0,
        ).animate(
          CurvedAnimation(
            parent: _shimmerController,
            curve: Curves.easeInOut,
          ),
        );
    _shimmerController.repeat();
  }

  @override
  void dispose() {
    _shimmerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmerAnimation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            shape: widget.shape,
            borderRadius: widget.shape == BoxShape.rectangle
                ? widget.borderRadius
                : null,
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [
                Colors.grey[300]!,
                Colors.grey[100]!,
                Colors.grey[300]!,
              ],
              stops: const [0.0, 0.5, 1.0],
              transform: GradientRotation(_shimmerAnimation.value * 3.14159),
            ),
          ),
        );
      },
    );
  }
}
