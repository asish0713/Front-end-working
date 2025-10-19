// Entity representing authentication tokens for a user session.

import 'package:equatable/equatable.dart';

// TokenEntity holds access and refresh tokens, and supports value equality.
class TokenEntity extends Equatable {
  // Constructs a TokenEntity with required access and refresh tokens.
  const TokenEntity({
    required this.accessToken,
    required this.refreshToken,
  });

  // The access token for API authentication.
  final String accessToken;
  // The refresh token for renewing the session.
  final String refreshToken;

  // Equatable props for value comparison.
  @override
  List<Object?> get props => [accessToken, refreshToken];

  // String representation for debugging.
  @override
  String toString() {
    return 'TokenEntity(accessToken: $accessToken, refreshToken: $refreshToken)';
  }
}