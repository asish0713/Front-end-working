import 'package:equatable/equatable.dart';

enum InviteeStatus {
  invited,
  accepted,
}

class InviteeEntity extends Equatable {
  final String id;
  final String contactType;
  final String contactValue;
  final InviteeStatus status;
  final String token;
  final String link;
  final DateTime expiresAt;
  final DateTime? acceptedAt;
  final DateTime createdAt;
  final bool isExpired;

  const InviteeEntity({
    required this.id,
    required this.contactType,
    required this.contactValue,
    required this.status,
    required this.token,
    required this.link,
    required this.expiresAt,
    this.acceptedAt,
    required this.createdAt,
    required this.isExpired,
  });

  @override
  List<Object?> get props => [
        id,
        contactType,
        contactValue,
        status,
        token,
        link,
        expiresAt,
        acceptedAt,
        createdAt,
        isExpired,
      ];
}

class InviteeListEntity extends Equatable {
  final String message;
  final List<InviteeEntity> invitations;
  final int total;

  const InviteeListEntity({
    required this.message,
    required this.invitations,
    required this.total,
  });

  @override
  List<Object?> get props => [message, invitations, total];
}
