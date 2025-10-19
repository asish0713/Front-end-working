import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'overview_item.dart';

/// Enum representing different sections in the profile page
enum OverviewSection { personas, connect, help }

/// Extension providing additional functionality for ProfileSection enum
extension OverviewSectionExtension on OverviewSection {
  /// Returns the unique identifier for this section
  String get id => name;

  /// Returns the localized title for this section
  String getTitle(BuildContext context) => switch (this) {
    OverviewSection.personas => L10n.of(context)!.personas,
    //OverviewSection.sonaVoice => L10n.of(context)!.sonaVoice,
    OverviewSection.connect => L10n.of(context)!.connect,
    OverviewSection.help => L10n.of(context)!.help,
  };

  /// Returns the list of items belonging to this section
  List<OverviewItem> get items => switch (this) {
    OverviewSection.personas => [
      OverviewItem.personalityTraits,
      OverviewItem.incompletePersonas,
      OverviewItem.deletedPersonas,
      OverviewItem.deactivatedPersonas,
    ],
    // OverviewSection.sonaVoice => [
    //   OverviewItem.voiceAvatar,
    // ],
    OverviewSection.connect => [
      // OverviewItem.inviteContact,
      // OverviewItem.connectedContacts,
      OverviewItem.referrals,
      //  OverviewItem.invitedReferrals,
    ],
    OverviewSection.help => [
      OverviewItem.provideFeedback,
      OverviewItem.support,
      OverviewItem.about,
    ],
  };

  /// Returns all profile sections in display order
  static List<OverviewSection> get allSections => [
    OverviewSection.personas,
    //OverviewSection.sonaVoice,
    OverviewSection.connect,
    OverviewSection.help,
  ];
}
