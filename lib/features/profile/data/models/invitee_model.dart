import 'package:sona_mobile/features/profile/domain/entities/invitee_entity.dart';

class InviteeModel extends InviteeEntity {
  const InviteeModel({
    required super.id,
    required super.contactType,
    required super.contactValue,
    required super.status,
    required super.token,
    required super.link,
    required super.expiresAt,
    super.acceptedAt,
    required super.createdAt,
    required super.isExpired,
  });

  factory InviteeModel.fromJson(Map<String, dynamic> json) {
    return InviteeModel(
      id: json['id'] as String,
      contactType: json['contactType'] as String,
      contactValue: json['contactValue'] as String,
      status: _parseStatus(json['status'] as String),
      token: json['token'] as String,
      link: json['link'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
      acceptedAt: json['acceptedAt'] != null 
          ? DateTime.parse(json['acceptedAt'] as String)
          : null,
      createdAt: DateTime.parse(json['createdAt'] as String),
      isExpired: json['isExpired'] as bool,
    );
  }

  static InviteeStatus _parseStatus(String status) {
    switch (status.toLowerCase()) {
      case 'accepted':
        return InviteeStatus.accepted;
      case 'invited':
        return InviteeStatus.invited;
      default:
        return InviteeStatus.invited;
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'contactType': contactType,
      'contactValue': contactValue,
      'status': status.name,
      'token': token,
      'link': link,
      'expiresAt': expiresAt.toIso8601String(),
      'acceptedAt': acceptedAt?.toIso8601String(),
      'createdAt': createdAt.toIso8601String(),
      'isExpired': isExpired,
    };
  }

  InviteeEntity toEntity() {
    return InviteeEntity(
      id: id,
      contactType: contactType,
      contactValue: contactValue,
      status: status,
      token: token,
      link: link,
      expiresAt: expiresAt,
      acceptedAt: acceptedAt,
      createdAt: createdAt,
      isExpired: isExpired,
    );
  }
}

class InviteeListModel extends InviteeListEntity {
  const InviteeListModel({
    required super.message,
    required super.invitations,
    required super.total,
  });

  factory InviteeListModel.fromJson(Map<String, dynamic> json) {
    final invitationsList = json['invitations'] as List<dynamic>;
    final invitations = invitationsList
        .map((item) => InviteeModel.fromJson(item as Map<String, dynamic>))
        .toList();

    return InviteeListModel(
      message: json['message'] as String,
      invitations: invitations,
      total: json['total'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'invitations': invitations
          .map((invitation) => (invitation as InviteeModel).toJson())
          .toList(),
      'total': total,
    };
  }

  InviteeListEntity toEntity() {
    return InviteeListEntity(
      message: message,
      invitations: invitations.map((inv) => (inv as InviteeModel).toEntity()).toList(),
      total: total,
    );
  }
}
