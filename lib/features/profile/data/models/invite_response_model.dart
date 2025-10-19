import 'package:sona_mobile/features/profile/domain/entities/invite_response_entity.dart';

class InviteResponseModel extends InviteResponseEntity {
  const InviteResponseModel({
    required super.message,
    required super.status,
    required super.link,
    required super.token,
    required super.expiresAt,
  });

  factory InviteResponseModel.fromJson(Map<String, dynamic> json) {
    return InviteResponseModel(
      message: json['message'] as String,
      status: json['status'] as String,
      link: json['link'] as String,
      token: json['token'] as String,
      expiresAt: DateTime.parse(json['expiresAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'status': status,
      'link': link,
      'token': token,
      'expiresAt': expiresAt.toIso8601String(),
    };
  }

  InviteResponseEntity toEntity() {
    return InviteResponseEntity(
      message: message,
      status: status,
      link: link,
      token: token,
      expiresAt: expiresAt,
    );
  }
}
