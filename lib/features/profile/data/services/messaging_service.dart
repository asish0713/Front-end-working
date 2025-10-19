import 'dart:io';

import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/l10n/app_localizations.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/contact_entity.dart';
import 'package:url_launcher/url_launcher.dart';

class MessagingService {
  factory MessagingService() => _instance;
  const MessagingService._internal();
  static const MessagingService _instance = MessagingService._internal();

  /// Generate invite message with deeplink from user
  String _generateInviteMessage(
    BuildContext context,
    String contactName,
    UserEntity user,
  ) {
    final shareTitle = L10n.of(context)!.shareTitle;
    return '''
$shareTitle
${user.deeplink}
''';
  }

  /// Generate invite message with custom link
  String _generateInviteMessageWithLink(
    BuildContext context,
    String contactName,
    String inviteLink,
  ) {
    final shareTitle = L10n.of(context)!.shareTitle;
    return '''
$shareTitle
$inviteLink
''';
  }

  /// Send SMS message to contact
  Future<bool> sendSMSToContact(
    BuildContext context,
    ContactEntity contact,
    UserEntity user,
  ) async {
    try {
      final phoneNumber = contact.phoneNumber;
      if (phoneNumber == null || phoneNumber.isEmpty) {
        throw Exception('Contact has no phone number');
      }

      final message = _generateInviteMessage(context, contact.name, user);
      final encodedMessage = Uri.encodeComponent(message);

      String smsUrl;
      if (Platform.isIOS) {
        smsUrl = 'sms:$phoneNumber&body=$encodedMessage';
      } else {
        smsUrl = 'sms:$phoneNumber?body=$encodedMessage';
      }

      final uri = Uri.parse(smsUrl);

      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri);
      } else {
        throw Exception('Cannot launch SMS app');
      }
    } catch (e) {
      throw Exception('Failed to send SMS: $e');
    }
  }

  /// Send SMS message to contact with custom invite link
  Future<bool> sendSMSWithInviteLink(
    BuildContext context,
    ContactEntity contact,
    String inviteLink,
  ) async {
    try {
      final phoneNumber = contact.phoneNumber;
      if (phoneNumber == null || phoneNumber.isEmpty) {
        throw Exception('Contact has no phone number');
      }

      final message = _generateInviteMessageWithLink(
        context,
        contact.name,
        inviteLink,
      );
      final encodedMessage = Uri.encodeComponent(message);

      String smsUrl;
      if (Platform.isIOS) {
        smsUrl = 'sms:$phoneNumber&body=$encodedMessage';
      } else {
        smsUrl = 'sms:$phoneNumber?body=$encodedMessage';
      }

      final uri = Uri.parse(smsUrl);

      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri);
      } else {
        throw Exception('Cannot launch SMS app');
      }
    } catch (e) {
      throw Exception('Failed to send SMS: $e');
    }
  }

  /// Show sharing options bottom sheet
  Future<void> showSharingOptions({
    required ContactEntity contact,
    required Function(String) onOptionSelected,
  }) async {
    final options = <String>[];

    if (contact.phoneNumber?.isNotEmpty == true) {
      options.addAll(['SMS', 'WhatsApp']);
    }

    if (contact.email?.isNotEmpty == true) {
      options.add('Email');
    }

    if (options.isEmpty) {
      throw Exception('No sharing options available for this contact');
    }

    // Return available options - UI will handle the bottom sheet
    for (final option in options) {
      onOptionSelected(option);
    }
  }

  /// Execute sharing based on selected option
  Future<bool> share(
    BuildContext context,
    ContactEntity contact,
    UserEntity user,
  ) async {
    return await sendSMSToContact(context, contact, user);
  }
}
