import 'package:flutter/material.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';

abstract class ContactsEvent extends BaseEvent {
  const ContactsEvent();

  @override
  List<Object?> get props => [];
}

class RequestContactsPermissionEvent extends ContactsEvent {
  const RequestContactsPermissionEvent();
}

class LoadContactsEvent extends ContactsEvent {
  const LoadContactsEvent();
}

class SearchContactsEvent extends ContactsEvent {
  final String query;

  const SearchContactsEvent(this.query);

  @override
  List<Object?> get props => [query];
}

class InviteContactEvent extends ContactsEvent {
  final String contactId;

  const InviteContactEvent(this.contactId);

  @override
  List<Object?> get props => [contactId];
}

class ResendReferralEvent extends ContactsEvent {
  final String contactId;

  const ResendReferralEvent(this.contactId);

  @override
  List<Object?> get props => [contactId];
}

class ShareWithContactEvent extends ContactsEvent {
  final String contactId;
  final String sharingMethod;
  final BuildContext context;

  const ShareWithContactEvent({
    required this.contactId,
    required this.sharingMethod,
    required this.context,
  });

  @override
  List<Object?> get props => [contactId, sharingMethod, context];
}

class ShareInviteLinkEvent extends ContactsEvent {
  final String contactId;
  final String inviteLink;
  final BuildContext context;

  const ShareInviteLinkEvent({
    required this.contactId,
    required this.inviteLink,
    required this.context,
  });

  @override
  List<Object?> get props => [contactId, inviteLink, context];
}
