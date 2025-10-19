import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:dartz/dartz.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/error/exceptions.dart';
import 'package:sona_mobile/core/error/failure.dart';

/// Abstract service for social authentication.
/// Provides methods for Google and Apple sign-in.
abstract class SocialAuthService {
  /// Signs in with Google and returns either a [Failure] or the ID token.
  Future<Either<Failure, String>> signInWithGoogle();

  /// Signs in with Apple and returns either a [Failure] or the ID token.
  Future<Either<Failure, String>> signInWithApple();
}

/// Implementation of [SocialAuthService] for Google and Apple sign-in.
class SocialAuthServiceImpl implements SocialAuthService {
  /// Constructor accepting a [GoogleSignIn] instance.
  SocialAuthServiceImpl(this._googleSignIn);

  /// The Google sign-in instance.
  final GoogleSignIn _googleSignIn;

  /// Signs in with Google and returns the ID token.
  @override
  Future<Either<Failure, String>> signInWithGoogle() async {
    try {
      // Initialize Google sign-in with server client ID.
      await _googleSignIn.initialize(serverClientId: Endpoints.serverClientId);

      // Authenticate with Google.
      final googleUser = await _googleSignIn.authenticate(
        scopeHint: <String>['email', 'profile'],
      );

      final googleAuth = googleUser.authentication;

      // Check if ID token is available.
      if (googleAuth.idToken == null) {
        throw SocialLoginException(message: 'Failed to get Google ID token.');
      }

      return Right(googleAuth.idToken!);
    } catch (e) {
      // Return authentication failure on error.
      return Left(AuthenticationFailure(message: e.toString()));
    }
  }

  /// Signs in with Apple and returns the identity token.
  @override
  Future<Either<Failure, String>> signInWithApple() async {
    // Generate a nonce to prevent replay attacks.
    final rawNonce = _generateNonce();
    final nonce = _sha256ofString(rawNonce);

    try {
      // Check if Apple sign-in is available.
      final isAvailable = await SignInWithApple.isAvailable();
      if (isAvailable) {
        // Request Apple ID credential.
        final credential = await SignInWithApple.getAppleIDCredential(
          scopes: [
            AppleIDAuthorizationScopes.email,
            AppleIDAuthorizationScopes.fullName,
          ],
          nonce: nonce,
        );
        return Right(credential.identityToken!);
      }

      // Return failure if Apple sign-in is not available.
      return const Left(
        AuthenticationFailure(message: 'SignIn with Apple not available'),
      );
    } catch (e) {
      // Return authentication failure on error.
      return Left(AuthenticationFailure(message: e.toString()));
    }
  }

  /// Generates a cryptographically secure random nonce for credential requests.
  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  /// Returns the sha256 hash of [input] in hex notation.
  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}