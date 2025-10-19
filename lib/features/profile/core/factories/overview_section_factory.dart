import 'package:flutter/material.dart';
import 'package:sona_mobile/features/profile/core/enums/overview_item.dart';
import 'package:sona_mobile/features/profile/core/enums/overview_section.dart';
import 'package:sona_mobile/features/profile/core/interfaces/overview_page_handlers.dart';
import 'package:sona_mobile/features/profile/domain/entities/overview_section_entity.dart';

/// Factory class for creating ProfileSectionEntity from enums
class OverviewSectionFactory {
  /// Creates a ProfileSectionEntity from a ProfileSection enum
  static OverviewSectionEntity createSection(
    OverviewSection section,
    BuildContext context, {
    required OverviewPageHandlers handlers,
    int incompletePersonasCount = 0,
  }) {
    return OverviewSectionEntity(
      id: section.id,
      title: section.getTitle(context),
      items: section.items
          .map<OverviewItemEntity>(
            (item) => createItem(
              item,
              context,
              handlers: handlers,
              badgeCount: item == OverviewItem.incompletePersonas
                  ? incompletePersonasCount
                  : null,
            ),
          )
          .toList(),
    );
  }

  /// Creates a ProfileItemEntity from a ProfileItem enum
  static OverviewItemEntity createItem(
    OverviewItem item,
    BuildContext context, {
    required OverviewPageHandlers handlers,
    int? badgeCount,
  }) {
    return OverviewItemEntity(
      id: item.id,
      title: item.getTitle(context),
      badgeCount: item.hasBadge ? badgeCount : null,
      onTap: () => _getItemHandler(item, context, handlers),
    );
  }

  /// Creates all profile sections
  static List<OverviewSectionEntity> createAllSections(
    BuildContext context, {
    int incompletePersonasCount = 0,
    required OverviewPageHandlers handlers,
  }) {
    return OverviewSectionExtension.allSections
        .map(
          (section) => createSection(
            section,
            context,
            incompletePersonasCount: incompletePersonasCount,
            handlers: handlers,
          ),
        )
        .toList();
  }

  /// Gets the appropriate handler for a profile item
  static void _getItemHandler(
    OverviewItem item,
    BuildContext context,
    OverviewPageHandlers handlers,
  ) {
    switch (item) {
      // Personas section
      case OverviewItem.personalityTraits:
        handlers.handlePersonalityTraitsTap(context);
      case OverviewItem.incompletePersonas:
        handlers.handleIncompletePersonasTap(context);
      case OverviewItem.deletedPersonas:
        handlers.handleDeletedPersonasTap(context);
      case OverviewItem.deactivatedPersonas:
        handlers.handleDeactivatedPersonasTap(context);

      // Sona Voice section
      // case OverviewItem.voiceAvatar:
      //   handlers.handleVoiceAvatarTap(context);

      // Connect section
      case OverviewItem.inviteContact:
        handlers.handleInviteContactTap(context);
      case OverviewItem.connectedContacts:
        handlers.handleConnectedContactsTap(context);
      case OverviewItem.referrals:
        handlers.handleReferralsTap(context);
      case OverviewItem.invitedReferrals:
        handlers.handleInvitedReferralsTap(context);

      // Help section
      case OverviewItem.provideFeedback:
        handlers.handleProvideFeedbackTap(context);
      case OverviewItem.support:
        handlers.handleSupportTap(context);
      case OverviewItem.about:
        handlers.handleAboutTap(context);
    }
  }
}
