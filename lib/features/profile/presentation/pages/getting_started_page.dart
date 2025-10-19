import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sona_mobile/core/constants/assets.dart';
import 'package:sona_mobile/core/constants/colors.dart';
import 'package:sona_mobile/core/presentation/base/base_page.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/core/presentation/widgets/typography_text.dart';
import 'package:sona_mobile/core/utils/device_utils.dart';
import 'package:sona_mobile/features/profile/presentation/pages/getting_started_review_page.dart';

/// Enum that represents the different **Getting Started** options.
///
/// Each enum value contains:
/// - [assetName]: The asset (icon/image) representing the option.
/// - [displayName]: The main title of the option.
/// - [action]: A short label for the action the option performs.
enum GettingStartedType {
  createMessage(Assets.newMessage, 'Create Message', 'Create New Message'),
  setupVoiceAvatar(Assets.voiceAvatar, 'Set up Voice Avatar', 'Voice Avatar'),
  connectWithOthers(
    Assets.connectAccount,
    'Connect With Others',
    'Connect Contacts',
  ),
  buildCustomPersona(
    Assets.personaBuilder,
    'Build Custom Persona',
    'Persona Builder',
  ),
  manageYourAccount(
    Assets.subscription,
    'Manage Your Account',
    'Manage Account',
  );

  const GettingStartedType(this.assetName, this.displayName, this.action);

  /// The image asset associated with this option.
  final String assetName;

  /// The display name shown in the list.
  final String displayName;

  /// The action label used in navigation/review page.
  final String action;

  /// Returns a [GettingStartedType] from its [assetName].
  ///
  /// Throws [ArgumentError] if no matching enum value is found.
  static GettingStartedType fromAssetName(String assetName) {
    return GettingStartedType.values.firstWhere(
      (type) => type.assetName == assetName,
      orElse: () => throw ArgumentError('Unknown assetName: $assetName'),
    );
  }
}

/// Page that lists the **Getting Started** options for a user profile.
///
/// Each item navigates to a [GettingStartedReviewPage] for further setup.
class GettingStartedPage extends StatelessWidget {
  const GettingStartedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios,
            color: AppColors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
        title: TypographyText.header(
          L10n.of(context)!.getStarted,
          textAlign: TextAlign.center,
        ),
        centerTitle: true,
      ),
      body: const _GettingStartedBody(),
    );
  }
}

/// The body of [GettingStartedPage].
///
/// Displays a sectioned list of "Getting Started" items with navigation actions.
class _GettingStartedBody extends BasePage {
  const _GettingStartedBody();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Container wrapping the list of Getting Started items.
          Container(
            decoration: BoxDecoration(
              color: AppColors.profileSectionBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Column(
              children: _buildAboutItems(context).asMap().entries.map((entry) {
                final index = entry.key;
                final item = entry.value;
                final isLast = index == _buildAboutItems(context).length - 1;

                return Column(
                  children: [
                    _buildProfileItem(
                      context: context,
                      title: item['title'] as String,
                      onTap: item['onTap'] as VoidCallback,
                    ),
                    // Divider between list items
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
        ],
      ),
    );
  }

  /// Builds the list of **Getting Started** items with their navigation actions.
  List<Map<String, dynamic>> _buildAboutItems(BuildContext context) {
    return [
      {
        'title': context.language.createMessage,
        'onTap': () => _navigateGettingStartedReview(
          context,
          GettingStartedType.createMessage,
        ),
      },
      {
        'title': context.language.setupVoiceAvatar,
        'onTap': () => _navigateGettingStartedReview(
          context,
          GettingStartedType.setupVoiceAvatar,
        ),
      },
      {
        'title': context.language.connectWithOthers,
        'onTap': () => _navigateGettingStartedReview(
          context,
          GettingStartedType.connectWithOthers,
        ),
      },
      {
        'title': context.language.buildCustomPersona,
        'onTap': () => _navigateGettingStartedReview(
          context,
          GettingStartedType.buildCustomPersona,
        ),
      },
      {
        'title': context.language.manageYourAccount,
        'onTap': () => _navigateGettingStartedReview(
          context,
          GettingStartedType.manageYourAccount,
        ),
      },
    ];
  }

  /// Builds a single profile list item with a forward navigation arrow.
  Widget _buildProfileItem({
    required BuildContext context,
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: TypographyText.profileItemText(title),
            ),
            const Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: AppColors.textGreyColor,
            ),
          ],
        ),
      ),
    );
  }

  /// Navigates to the [GettingStartedReviewPage] for the selected [type].
  void _navigateGettingStartedReview(
    BuildContext context,
    GettingStartedType type,
  ) {
    navigateForResult(
      context,
      GettingStartedReviewPage(type: type),
    );
  }
}
