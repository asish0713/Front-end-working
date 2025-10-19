import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';

import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:sona_mobile/features/profile/data/services/contacts_service.dart';
import 'package:sona_mobile/features/profile/data/services/messaging_service.dart';
import 'package:sona_mobile/features/profile/domain/entities/contact_entity.dart';
import 'package:sona_mobile/features/profile/domain/entities/invitee_entity.dart';
import 'package:sona_mobile/features/profile/domain/usecases/get_invitee_list_usecase.dart';
import 'package:sona_mobile/features/profile/domain/usecases/invite_contact_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/contacts_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/contacts_state.dart';

class ContactsBloc extends BaseBloc<ContactsEvent, ContactsState> {
  final ContactsService contactsService;
  final MessagingService messagingService;
  final AuthBloc authBloc;
  final InviteContactUseCase inviteContactUseCase;
  final GetInviteeListUseCase getInviteeListUseCase;

  ContactsBloc({
    required this.contactsService,
    required this.messagingService,
    required this.authBloc,
    required this.inviteContactUseCase,
    required this.getInviteeListUseCase,
  }) : super(const ContactsInitial()) {
    on<RequestContactsPermissionEvent>(_onRequestContactsPermission);
    on<LoadContactsEvent>(_onLoadContacts);
    on<SearchContactsEvent>(_onSearchContacts);
    on<InviteContactEvent>(_onInviteContact);
    on<ResendReferralEvent>(_onResendReferral);
    on<ShareWithContactEvent>(_onShareWithContact);
    on<ShareInviteLinkEvent>(_onShareInviteLink);
  }

  Future<void> _onRequestContactsPermission(
    RequestContactsPermissionEvent event,
    Emitter<ContactsState> emit,
  ) async {
    emit(const ContactsPermissionRequesting());

    try {
      final hasPermission = await contactsService.requestContactsPermission();

      if (hasPermission) {
        add(const LoadContactsEvent());
      } else {
        emit(const ContactsPermissionDenied());
      }
    } catch (e) {
      emit(ContactsError('Failed to request permission: $e'));
    }
  }

  Future<void> _onLoadContacts(
    LoadContactsEvent event,
    Emitter<ContactsState> emit,
  ) async {
    emit(const ContactsLoading());

    try {
      // Load contacts from device
      final contacts = await contactsService.getContacts();

      // Load invitee list from API to sync status
      final inviteeResult = await getInviteeListUseCase(NoParams());

      List<ContactEntity> updatedContacts = contacts;

      inviteeResult.fold(
        (failure) {
          // If API fails, just use contacts as is
          print('Failed to load invitee list: ${failure.message}');
        },
        (inviteeList) {
          // Sync contact status with invitee list
          updatedContacts = _syncContactsWithInvitees(
            contacts,
            inviteeList.invitations,
          );
        },
      );

      emit(
        ContactsLoaded(
          contacts: updatedContacts,
          filteredContacts: updatedContacts,
        ),
      );
    } catch (e) {
      emit(ContactsError('Failed to load contacts: $e'));
    }
  }

  void _onSearchContacts(
    SearchContactsEvent event,
    Emitter<ContactsState> emit,
  ) {
    if (state is ContactsLoaded) {
      final currentState = state as ContactsLoaded;
      final query = event.query.toLowerCase();

      final filteredContacts = query.isEmpty
          ? currentState.contacts
          : currentState.contacts
                .where(
                  (contact) =>
                      contact.name.toLowerCase().contains(query) ||
                      (contact.phoneNumber?.contains(query) ?? false),
                )
                .toList();

      emit(
        currentState.copyWith(
          filteredContacts: filteredContacts,
          searchQuery: event.query,
        ),
      );
    }
  }

  Future<void> _onInviteContact(
    InviteContactEvent event,
    Emitter<ContactsState> emit,
  ) async {
    if (state is ContactsLoaded) {
      final currentState = state as ContactsLoaded;

      emit(
        ContactInviting(
          contactId: event.contactId,
          contacts: currentState.contacts,
          filteredContacts: currentState.filteredContacts,
          searchQuery: currentState.searchQuery,
        ),
      );

      try {
        // Find the contact to get phone number
        final contact = currentState.contacts.firstWhere(
          (c) => c.id == event.contactId,
        );

        if (contact.phoneNumber == null || contact.phoneNumber!.isEmpty) {
          throw Exception('Contact has no phone number');
        }

        // Call invite API
        final result = await inviteContactUseCase(
          InviteContactParams(
            contactType: 'phone',
            contactValue: contact.phoneNumber!,
          ),
        );

        result.fold(
          (failure) => throw Exception(failure.message),
          (inviteResponse) {
            // Emit success state with invite response for SMS sharing
            emit(
              ContactInviteSuccess(
                contactId: event.contactId,
                inviteResponse: inviteResponse,
                contacts: currentState.contacts,
                filteredContacts: currentState.filteredContacts,
                searchQuery: currentState.searchQuery,
              ),
            );
          },
        );
      } catch (e) {
        emit(ContactsError('Failed to invite contact: $e'));
      }
    }
  }

  Future<void> _onResendReferral(
    ResendReferralEvent event,
    Emitter<ContactsState> emit,
  ) async {
    if (state is ContactsLoaded) {
      final currentState = state as ContactsLoaded;

      try {
        // TODO: Implement actual resend referral API call
        await Future.delayed(const Duration(seconds: 1));

        // Update contact status back to invited
        final updatedContacts = currentState.contacts.map((contact) {
          if (contact.id == event.contactId) {
            return contact.copyWith(status: ContactStatus.invited);
          }
          return contact;
        }).toList();

        final updatedFilteredContacts = currentState.filteredContacts.map((
          contact,
        ) {
          if (contact.id == event.contactId) {
            return contact.copyWith(status: ContactStatus.invited);
          }
          return contact;
        }).toList();

        emit(
          ContactsLoaded(
            contacts: updatedContacts,
            filteredContacts: updatedFilteredContacts,
            searchQuery: currentState.searchQuery,
          ),
        );
      } catch (e) {
        emit(ContactsError('Failed to resend referral: $e'));
      }
    }
  }

  Future<void> _onShareWithContact(
    ShareWithContactEvent event,
    Emitter<ContactsState> emit,
  ) async {
    if (state is ContactsLoaded) {
      final currentState = state as ContactsLoaded;

      emit(
        ContactSharing(
          contactId: event.contactId,
          sharingMethod: event.sharingMethod,
          contacts: currentState.contacts,
          filteredContacts: currentState.filteredContacts,
          searchQuery: currentState.searchQuery,
        ),
      );

      try {
        // Find the contact
        final contact = currentState.contacts.firstWhere(
          (c) => c.id == event.contactId,
        );

        // Get current user from AuthBloc
        final authState = authBloc.state;
        if (authState.profile == null) {
          throw Exception('User not authenticated');
        }

        // Share via selected method
        final success = await messagingService.share(
          event.context,

          contact,
          authState.profile!,
        );

        if (success) {
          // Update contact status to invited after successful sharing
          final updatedContacts = currentState.contacts.map((contact) {
            if (contact.id == event.contactId) {
              return contact.copyWith(status: ContactStatus.invited);
            }
            return contact;
          }).toList();

          final updatedFilteredContacts = currentState.filteredContacts.map((
            contact,
          ) {
            if (contact.id == event.contactId) {
              return contact.copyWith(status: ContactStatus.invited);
            }
            return contact;
          }).toList();

          emit(
            ContactsLoaded(
              contacts: updatedContacts,
              filteredContacts: updatedFilteredContacts,
              searchQuery: currentState.searchQuery,
            ),
          );
        } else {
          // Sharing failed, go back to loaded state
          emit(
            ContactsLoaded(
              contacts: currentState.contacts,
              filteredContacts: currentState.filteredContacts,
              searchQuery: currentState.searchQuery,
            ),
          );
        }
      } catch (e) {
        emit(ContactsError('Failed to share with contact: $e'));
      }
    }
  }

  Future<void> _onShareInviteLink(
    ShareInviteLinkEvent event,
    Emitter<ContactsState> emit,
  ) async {
    if (state is ContactInviteSuccess) {
      final currentState = state as ContactInviteSuccess;

      emit(
        ContactSharing(
          contactId: event.contactId,
          sharingMethod: 'SMS',
          contacts: currentState.contacts,
          filteredContacts: currentState.filteredContacts,
          searchQuery: currentState.searchQuery,
        ),
      );

      try {
        // Find the contact
        final contact = currentState.contacts.firstWhere(
          (c) => c.id == event.contactId,
        );

        // Share via SMS with invite link
        final success = await messagingService.sendSMSWithInviteLink(
          event.context,
          contact,
          event.inviteLink,
        );

        if (success) {
          // Update contact status to invited after successful sharing
          final updatedContacts = currentState.contacts.map((contact) {
            if (contact.id == event.contactId) {
              return contact.copyWith(status: ContactStatus.invited);
            }
            return contact;
          }).toList();

          final updatedFilteredContacts = currentState.filteredContacts.map((
            contact,
          ) {
            if (contact.id == event.contactId) {
              return contact.copyWith(status: ContactStatus.invited);
            }
            return contact;
          }).toList();

          emit(
            ContactsLoaded(
              contacts: updatedContacts,
              filteredContacts: updatedFilteredContacts,
              searchQuery: currentState.searchQuery,
            ),
          );
        } else {
          // Sharing failed, go back to loaded state
          emit(
            ContactsLoaded(
              contacts: currentState.contacts,
              filteredContacts: currentState.filteredContacts,
              searchQuery: currentState.searchQuery,
            ),
          );
        }
      } catch (e) {
        emit(ContactsError('Failed to share invite link: $e'));
      }
    }
  }

  /// Sync contacts with invitee list from API
  List<ContactEntity> _syncContactsWithInvitees(
    List<ContactEntity> contacts,
    List<InviteeEntity> invitees,
  ) {
    return contacts.map((contact) {
      // Find matching invitee by phone number
      final matchingInvitee = invitees.cast<InviteeEntity?>().firstWhere(
        (invitee) =>
            invitee?.contactType == 'phone' &&
            invitee?.contactValue == contact.phoneNumber,
        orElse: () => null,
      );

      // If no matching invitee found, keep original status
      if (matchingInvitee == null) {
        return contact;
      }

      // Map invitee status to contact status
      ContactStatus newStatus;
      switch (matchingInvitee.status) {
        case InviteeStatus.accepted:
          newStatus = ContactStatus.accepted;
          break;
        case InviteeStatus.invited:
          newStatus = ContactStatus.resendReferral;
          break;
      }

      return contact.copyWith(status: newStatus);
    }).toList();
  }
}
