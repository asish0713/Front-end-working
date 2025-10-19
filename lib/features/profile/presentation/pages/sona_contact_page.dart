import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/constants/dimens.dart';
import 'package:sona_mobile/core/constants/typography.dart';
import 'package:sona_mobile/core/constants/mocks.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/widgets/common_dialog.dart';
import 'package:sona_mobile/core/presentation/widgets/svg_image.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/onboarding/presentation/widgets/trait_slider.dart';
import 'package:sona_mobile/features/profile/core/constants/profile_constants.dart';

/// A page that displays a user's contact information, traits, and
/// connection status.
///
/// - If [isConnected] is true, the page shows connection-related UI.
/// - Displays user profile info, avatar, traits comparison, and optional
///   connect/disconnect buttons.
class SonaContactPage extends BasePage {
  /// Creates a [SonaContactPage].
  const SonaContactPage({
    required this.isConnected,
    required this.userId,
    super.key,
  });

  /// Whether the current user is already connected to this contact.
  final bool isConnected;

  /// The unique identifier of the contact user.
  final String userId;

  /// Default list of traits with fixed values,
  /// derived from [Mocks.traitList].
  List<TraitModel> get defaultTraits => [
        ...Mocks.traitList.map(
          (trait) => TraitModel(
            left: trait.left,
            keyLeft: trait.keyLeft,
            right: trait.right,
            keyRight: trait.keyRight,
            leftDescription: trait.leftDescription,
            rightDescription: trait.rightDescription,
            value: 0.5,
            otherValue: 0.8,
          ),
        ),
      ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: AppColors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => context.pop(),
        ),
        title: TypographyText.header(
          isConnected
              ? context.language.connectedContactsHeader
              : context.language.contactHeader,
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
        scrolledUnderElevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: AppColors.textPrimary),
            onPressed: () => context.pop(),
          ),
        ],
      ),

      /// Builds content based on [AuthState].
      /// - Shows profile when authenticated.
      /// - Shows loader otherwise.
      body: BlocBuilder<AuthBloc, AuthState>(
        builder: (context, state) {
          if (state.isAuth && state.profile != null) {
            return _buildMainContent(context, state.profile!);
          }
          return const Center(
            child: CircularProgressIndicator(),
          );
        },
      ),
    );
  }

  /// Builds the main content with profile data.
  Widget _buildMainContent(BuildContext context, UserEntity profile) {
    return SingleChildScrollView(
      child: Column(
        children: [
          _buildHeaderSection(context, profile),
          _buildTraitsUsersSection(context, profile),
          // _buildButtons(context), // Buttons available with API integration
        ],
      ),
    );
  }

  /// Builds the top header section containing:
  /// - User avatar
  /// - Name
  /// - Role
  /// - Profile chart visualization
  Widget _buildHeaderSection(BuildContext context, UserEntity profile) {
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
              top: Dimens.lg.w,
              left: Dimens.lg.w,
              right: Dimens.lg.w,
              bottom: Dimens.lg.w,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: avatarSize),
                TypographyText.heading2(
                  // TODO: Replace with API data
                  'Anmol Bhandari',
                  color: AppColors.textPrimary,
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: Dimens.xs.h),

                /// Role section
                TypographyText.profileRole(
                  profile.preference?.roles.firstOrNull ??
                      context.language.sipersonality,
                  fontSize: 14.sp,
                  color: AppColors.greenColor,
                ),
                SizedBox(height: Dimens.xxl.h),

                /// Chart profile placeholder
                const SvgImageWidget(assetName: Assets.chart1),
                SizedBox(height: Dimens.xxl.h),
              ],
            ),
          ),

          /// Avatar overlayed at top center
          Positioned(
            top: -avatarSize / 1.2,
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

  /// Builds the main avatar for the profile.
  ///
  /// Shows either:
  /// - [NetworkImage] if profile picture is available.
  /// - Default placeholder icon otherwise.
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
              size: Dimens.xxxxxl.w,
            )
          : null,
    );
  }

  /// Builds the traits + user comparison section.
  ///
  /// Includes:
  /// - Title and description text.
  /// - Comparison avatars (You vs. Contact).
  /// - Sliders for personality traits.
  Widget _buildTraitsUsersSection(BuildContext context, UserEntity profile) {
    const name = 'Anmol'; // TODO: Replace with API data

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: Dimens.md.w),
      child: Column(
        children: [
          SizedBox(height: 14.h),
          TypographyText.contactTitle(
            context.language.contactTitle(name),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 6.h),

          /// Personality interaction description
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppTypography.contactDescription,
                children: [
                  TextSpan(
                    text: name,
                    style: AppTypography.contactUserName,
                  ),
                  const TextSpan(
                    text:
                        ' communicates with boldness and urgency, pushing things forward quickly and directly. ',
                  ),
                  TextSpan(
                    text: context.language.you,
                    style: AppTypography.contactUserName,
                  ),
                  const TextSpan(
                    text:
                        ' bring a steady, thoughtful tone that values clarity, care, and emotional nuance. ',
                  ),
                  TextSpan(
                    text: context.language.together,
                    style: AppTypography.contactUserName,
                  ),
                  const TextSpan(
                    text:
                        ' balance speed with depth and action with intention.',
                  ),
                ],
              ),
            ),
          ),

          SizedBox(height: 25.h),

          /// Contact relationship info row
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildAvatarProfile(profile.picture, context.language.you),
              SizedBox(width: Dimens.lineHeight10.w),
              const SvgImageWidget(assetName: Assets.addGreen),
              SizedBox(width: Dimens.lineHeight10.w),
              _buildAvatarProfile(profile.picture, name),
            ],
          ),

          SizedBox(height: Dimens.xl.h),

          _buildTraitsSliders(context),
        ],
      ),
    );
  }

  /// Builds a small avatar + name pair for a user.
  Widget _buildAvatarProfile(String? picture, String name) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: Colors.grey[300],
          backgroundImage: picture != null && picture.isNotEmpty
              ? NetworkImage(picture)
              : null,
          child: picture == null || picture.isEmpty
              ? Icon(Icons.person, color: Colors.grey[600])
              : null,
        ),
        const SizedBox(width: 10),
        TypographyText(
          name,
          style: AppTypography.contactName,
        ),
      ],
    );
  }

  /// Builds the list of trait sliders using [defaultTraits].
  Widget _buildTraitsSliders(BuildContext context) {
    return Column(
      children: defaultTraits.map((trait) {
        return TraitSlider(
          trait: trait,
          onChanged: null, // Non-interactive for now
        );
      }).toList(),
    );
  }

  /// Builds connect/disconnect and save buttons.
  ///
  // Removed unused _buildButtons method

  /// Shows a disconnect confirmation dialog.
  void disconnect(BuildContext context) {
    context.showCommonDialog(
      title: context.language.disconnect,
      description: context.language.titleDisconnectConnectionDialog,
      buttonCancel: context.language.cancel,
      buttonConfirm: context.language.disconnect,
      iconCloseWidget: const SvgImageWidget(assetName: Assets.disconnect),
    );
  }
}
