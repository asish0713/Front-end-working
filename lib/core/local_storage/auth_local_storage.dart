import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Abstract class for local authentication token storage.
/// Defines methods for saving, retrieving, and clearing tokens.
abstract class AuthLocalStorage {
  /// Saves access and refresh tokens.
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  });

  /// Retrieves the access token.
  Future<String?> getAccessToken();

  /// Retrieves the refresh token.
  Future<String?> getRefreshToken();

  /// Clears both access and refresh tokens.
  Future<void> clearTokens();
}

/// Implementation of [AuthLocalStorage] using [FlutterSecureStorage].
class AuthLocalStorageImpl implements AuthLocalStorage {
  /// Constructor accepting a [FlutterSecureStorage] instance.
  AuthLocalStorageImpl(this._storage);

  /// The secure storage instance.
  final FlutterSecureStorage _storage;

  /// Key for storing the access token.
  static const _accessTokenKey = 'access_token';

  /// Key for storing the refresh token.
  static const _refreshTokenKey = 'refresh_token';

  /// Reads the access token from secure storage.
  @override
  Future<String?> getAccessToken() => _storage.read(key: _accessTokenKey);

  /// Reads the refresh token from secure storage.
  @override
  Future<String?> getRefreshToken() => _storage.read(key: _refreshTokenKey);

  /// Writes access and refresh tokens to secure storage.
  @override
  Future<void> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    await _storage.write(key: _accessTokenKey, value: accessToken);
    await _storage.write(key: _refreshTokenKey, value: refreshToken);
  }

  /// Deletes access and refresh tokens from secure storage.
  @override
  Future<void> clearTokens() async {
    await _storage.delete(key: _accessTokenKey);
    await _storage.delete(key: _refreshTokenKey);
  }
}