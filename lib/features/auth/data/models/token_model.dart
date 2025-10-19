// Model for handling authentication tokens, including conversion utilities.

import 'package:sona_mobile/features/auth/domain/entities/token_entity.dart';

// TokenModel extends TokenEntity and provides JSON/model conversion logic.
class TokenModel extends TokenEntity {
  // Constructs a TokenModel with required access and refresh tokens.
  const TokenModel({
    required super.accessToken,
    required super.refreshToken,
  });

  // Creates a TokenModel from a JSON map.
  factory TokenModel.fromJson(Map<String, dynamic> json) {
    return TokenModel(
      accessToken: json['accessToken']?.toString() ?? '',
      refreshToken: json['refreshToken']?.toString() ?? '',
    );
  }

  // Returns a copy of TokenModel with updated fields.
  TokenModel copyWith({
    String? accessToken,
    String? refreshToken,
  }) {
    return TokenModel(
      accessToken: accessToken ?? this.accessToken,
      refreshToken: refreshToken ?? this.refreshToken,
    );
  }

  // Converts the model to a TokenEntity.
  TokenEntity toEntity() {
    return TokenEntity(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  // Converts the model to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'accessToken': accessToken,
      'refreshToken': refreshToken,
    };
  }
}