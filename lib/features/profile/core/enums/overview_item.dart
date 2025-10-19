import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/features/profile/core/enums/overview_section.dart';

/// Enum representing individual items within profile sections
enum OverviewItem {
  // Personas section items
  personalityTraits,
  incompletePersonas,
  deletedPersonas,
  deactivatedPersonas,

  // Sona Voice section items
  // voiceAvatar,

  // Connect section items
  inviteContact,
  connectedContacts,
  referrals,
  invitedReferrals,

  // Help section items
  provideFeedback,
  support,
  about,
}

/// Extension providing additional functionality for ProfileItem enum
extension OverviewItemExtension on OverviewItem {
  /// Returns the unique identifier for this item
  String get id => name;

  /// Returns the localized title for this item
  String getTitle(BuildContext context) => switch (this) {
    // Personas items
    OverviewItem.personalityTraits => L10n.of(context)!.personalityTraits,
    OverviewItem.incompletePersonas => L10n.of(context)!.incompletePersonas,
    OverviewItem.deletedPersonas => L10n.of(context)!.deletedPersonas,
    OverviewItem.deactivatedPersonas => L10n.of(context)!.deactivatedPersonas,

    // Sona Voice items
    //   OverviewItem.voiceAvatar => L10n.of(context)!.voiceAvatar,

    // Connect items
    OverviewItem.inviteContact => L10n.of(context)!.inviteContact,
    OverviewItem.connectedContacts => L10n.of(context)!.connectedContacts,
    OverviewItem.referrals => L10n.of(context)!.referrals,
    OverviewItem.invitedReferrals => L10n.of(context)!.invitedReferrals,

    // Help items
    OverviewItem.provideFeedback => L10n.of(context)!.provideFeedback,
    OverviewItem.support => L10n.of(context)!.support,
    OverviewItem.about => L10n.of(context)!.about,
  };

  /// Returns the section this item belongs to
  OverviewSection get section => switch (this) {
    OverviewItem.personalityTraits ||
    OverviewItem.incompletePersonas ||
    OverviewItem.deletedPersonas ||
    OverviewItem.deactivatedPersonas => OverviewSection.personas,

    //   OverviewItem.voiceAvatar => OverviewSection.sonaVoice,

    OverviewItem.inviteContact ||
    OverviewItem.connectedContacts ||
    OverviewItem.referrals ||
    OverviewItem.invitedReferrals => OverviewSection.connect,

    OverviewItem.provideFeedback ||
    OverviewItem.support ||
    OverviewItem.about => OverviewSection.help,
  };

  /// Returns whether this item should display a badge
  bool get hasBadge => this == OverviewItem.incompletePersonas;

  /// Returns the handler method name for this item
  String get handlerMethodName => switch (this) {
    OverviewItem.personalityTraits => 'handlePersonalityTraitsTap',
    OverviewItem.incompletePersonas => 'handleIncompletePersonasTap',
    OverviewItem.deletedPersonas => 'handleDeletedPersonasTap',
    OverviewItem.deactivatedPersonas => 'handleDeactivatedPersonasTap',
    // OverviewItem.voiceAvatar => 'handleVoiceAvatarTap',
    OverviewItem.inviteContact => 'handleInviteContactTap',
    OverviewItem.connectedContacts => 'handleConnectedContactsTap',
    OverviewItem.referrals => 'handleReferralsTap',
    OverviewItem.invitedReferrals => 'handleInvitedReferralsTap',
    OverviewItem.provideFeedback => 'handleProvideFeedbackTap',
    OverviewItem.support => 'handleSupportTap',
    OverviewItem.about => 'handleAboutTap',
  };
}
