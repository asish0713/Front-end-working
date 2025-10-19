import 'package:flutter/material.dart';

/// Interface defining all action handlers for profile page items
abstract class OverviewPageHandlers {
  // Personas section handlers
  void handlePersonalityTraitsTap(BuildContext context);
  void handleIncompletePersonasTap(BuildContext context);
  void handleDeletedPersonasTap(BuildContext context);
  void handleDeactivatedPersonasTap(BuildContext context);

  // Sona Voice section handlers
  void handleVoiceAvatarTap(BuildContext context);

  // Connect section handlers
  void handleInviteContactTap(BuildContext context);
  void handleConnectedContactsTap(BuildContext context);
  void handleReferralsTap(BuildContext context);
  void handleInvitedReferralsTap(BuildContext context);

  // Help section handlers
  void handleProvideFeedbackTap(BuildContext context);
  void handleSupportTap(BuildContext context);
  void handleAboutTap(BuildContext context);
}
