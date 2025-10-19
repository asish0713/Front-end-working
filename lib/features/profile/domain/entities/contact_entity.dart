import 'package:equatable/equatable.dart';

enum ContactStatus {
  notInvited,
  invited,
  accepted, // Mapped from InviteeStatus.accepted
  joined,
  resendReferral,
}

class ContactEntity extends Equatable {
  final String id;
  final String name;
  final String? phoneNumber;
  final String? email;
  final ContactStatus status;
  final String? avatarUrl;

  const ContactEntity({
    required this.id,
    required this.name,
    this.phoneNumber,
    this.email,
    required this.status,
    this.avatarUrl,
  });

  @override
  List<Object?> get props => [
    id,
    name,
    phoneNumber,
    email,
    status,
    avatarUrl,
  ];

  ContactEntity copyWith({
    String? id,
    String? name,
    String? phoneNumber,
    String? email,
    ContactStatus? status,
    String? avatarUrl,
  }) {
    return ContactEntity(
      id: id ?? this.id,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      status: status ?? this.status,
      avatarUrl: avatarUrl ?? this.avatarUrl,
    );
  }
}
