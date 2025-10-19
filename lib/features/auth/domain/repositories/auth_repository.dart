import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';
import 'package:sona_mobile/features/auth/domain/entities/personality_analysis_entity.dart';
import 'package:sona_mobile/features/auth/domain/entities/token_entity.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';

/// Different login methods supported by the app
enum LoginType { email, google, apple, linkedin }

/// Abstract definition of the authentication repository.
/// This defines all the methods related to authentication, 
/// profile management, and personality analysis.
/// Concrete implementations (e.g. API, local DB) will provide the actual logic.
abstract class AuthRepository {
  /// Stream of the current logged-in user.
  /// Emits `null` if no user is logged in.
  Stream<UserEntity?> get user;

  /// Login with the specified [type].
  /// - `email` & `password` are required for email login.
  /// - `token` is used for third-party logins (Google, Apple, etc.).
  Future<Either<Failure, void>> login({
    required LoginType type,
    String? email,
    String? password,
    String? token,
  });

  /// Login specifically with LinkedIn using [token].
  Future<Either<Failure, void>> loginWithLinkedIn({required String token});

  /// Logout the current user.
  Future<Either<Failure, void>> logout();

  /// Delete the current user account.
  Future<Either<Failure, void>> deleteAccount();

  /// Refresh the authentication token.
  Future<Either<Failure, TokenEntity>> refreshToken();

  /// Update the user profile with provided [data].
  Future<Either<Failure, UserModel>> updateUserProfile({
    required Map<String, dynamic> data,
  });

  /// Get the current user profile from remote source (e.g. API).
  Future<Either<Failure, UserEntity>> getUserProfile();

  /// Get the cached user profile (from local storage).
  Future<Either<Failure, UserEntity>> getCachedProfile();

  /// Save a user profile to cache (local storage).
  Future<Either<Failure, void>> cacheProfile(UserEntity profile);

  /// Update the user's profile image with an image located at [imagePath].
  Future<Either<Failure, String>> updateProfileImage(String imagePath);

  /// Get the number of incomplete personas (unfinished personality setup).
  Future<Either<Failure, int>> getIncompletePersonasCount();

  /// Perform personality analysis for a user given [userId] and their [linkedinUrl].
  Future<Either<Failure, PersonalityAnalysisEntity>> personalityAnalysis({
    required String userId,
    required String linkedinUrl,
  });

  /// Save personality behavioral factors for the user.
  Future<Either<Failure, void>> personalitySaveFactors({
    required String userId,
    required Map<String, dynamic> behavioralFactors,
  });

  /// Get the user's behavioral traits from personality analysis.
  Future<Either<Failure, Map<String, dynamic>>> personalityGetBehavioralTraits({
    required String userId,
  });
}
