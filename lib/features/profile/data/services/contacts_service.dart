import 'package:flutter/material.dart';
import 'package:flutter_contacts_service/flutter_contacts_service.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sona_mobile/features/profile/domain/entities/contact_entity.dart';
import 'package:sona_mobile/features/profile/presentation/widgets/permission_dialog.dart';

class ContactsService {
  factory ContactsService() => _instance;
  const ContactsService._internal();
  static const ContactsService _instance = ContactsService._internal();

  /// Request contacts permission
  Future<bool> requestContactsPermission() async {
    final status = await Permission.contacts.request();
    return status.isGranted;
  }

  /// Check if contacts permission is granted
  Future<bool> hasContactsPermission() async {
    final status = await Permission.contacts.status;
    return status.isGranted;
  }

  /// Get all contacts from device
  Future<List<ContactEntity>> getContacts() async {
    try {
      final hasPermission = await hasContactsPermission();
      if (!hasPermission) {
        throw Exception('Contacts permission not granted');
      }

      final contacts = await FlutterContactsService.getContacts();

      final filteredContacts =
          contacts
              .where(
                (contact) =>
                    (contact.displayName?.isNotEmpty ?? false) &&
                    ((contact.phones?.isNotEmpty ?? false) ||
                        (contact.emails?.isNotEmpty ?? false)),
              )
              .map(_mapToContactEntity)
              .toList()
            ..sort((a, b) => a.name.compareTo(b.name));
      return filteredContacts;
    } catch (e) {
      throw Exception('Failed to get contacts: $e');
    }
  }

  /// Map ContactInfo to ContactEntity
  ContactEntity _mapToContactEntity(ContactInfo contact) {
    final phoneNumber = (contact.phones?.isNotEmpty ?? false)
        ? contact.phones!.first.value
        : null;
    final email = (contact.emails?.isNotEmpty ?? false)
        ? contact.emails!.first.value
        : null;

    return ContactEntity(
      id: contact.identifier ?? '',
      name: contact.displayName ?? 'Unknown',
      phoneNumber: phoneNumber,
      email: email,
      status: ContactStatus.notInvited, // Default status
    );
  }

  /// Open app settings for permission
  Future<void> openAppSettings(BuildContext context) async {
    await PermissionDialog.showContactsPermissionDialog(context);
  }
}
