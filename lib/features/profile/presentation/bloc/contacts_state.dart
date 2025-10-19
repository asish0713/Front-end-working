import 'package:sona_mobile/core/presentation/base/base_state.dart';
import 'package:sona_mobile/features/profile/domain/entities/contact_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/invite_response_entity.dart';

abstract class ContactsState extends BaseState {
  const ContactsState();

  @override
  List<Object?> get props => [];
}

class ContactsInitial extends ContactsState {
  const ContactsInitial();
}

class ContactsPermissionRequesting extends ContactsState {
  const ContactsPermissionRequesting();
}

class ContactsPermissionDenied extends ContactsState {
  const ContactsPermissionDenied();
}

class ContactsLoading extends ContactsState {
  const ContactsLoading();
}

class ContactsLoaded extends ContactsState {
  final List<ContactEntity> contacts;
  final List<ContactEntity> filteredContacts;
  final String searchQuery;

  const ContactsLoaded({
    required this.contacts,
    required this.filteredContacts,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [contacts, filteredContacts, searchQuery];

  ContactsLoaded copyWith({
    List<ContactEntity>? contacts,
    List<ContactEntity>? filteredContacts,
    String? searchQuery,
  }) {
    return ContactsLoaded(
      contacts: contacts ?? this.contacts,
      filteredContacts: filteredContacts ?? this.filteredContacts,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

class ContactsError extends ContactsState {
  final String message;

  const ContactsError(this.message);

  @override
  List<Object?> get props => [message];
}

class ContactInviting extends ContactsState {
  final String contactId;
  final List<ContactEntity> contacts;
  final List<ContactEntity> filteredContacts;
  final String searchQuery;

  const ContactInviting({
    required this.contactId,
    required this.contacts,
    required this.filteredContacts,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [
    contactId,
    contacts,
    filteredContacts,
    searchQuery,
  ];
}

class ContactSharing extends ContactsState {
  final String contactId;
  final String sharingMethod;
  final List<ContactEntity> contacts;
  final List<ContactEntity> filteredContacts;
  final String searchQuery;

  const ContactSharing({
    required this.contactId,
    required this.sharingMethod,
    required this.contacts,
    required this.filteredContacts,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [
    contactId,
    sharingMethod,
    contacts,
    filteredContacts,
    searchQuery,
  ];
}

class ContactInviteSuccess extends ContactsState {
  final String contactId;
  final InviteResponseEntity inviteResponse;
  final List<ContactEntity> contacts;
  final List<ContactEntity> filteredContacts;
  final String searchQuery;

  const ContactInviteSuccess({
    required this.contactId,
    required this.inviteResponse,
    required this.contacts,
    required this.filteredContacts,
    this.searchQuery = '',
  });

  @override
  List<Object?> get props => [
    contactId,
    inviteResponse,
    contacts,
    filteredContacts,
    searchQuery,
  ];
}
