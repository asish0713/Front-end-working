// Implementation of the AuthRepository interface, handling authentication, user profile, and personality analysis logic.
// Integrates with remote and local data sources, manages user state, and provides conversion utilities.

import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/data/base/base_repository.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/local_storage/auth_local_storage.dart';
import 'package:sona_mobile/core/local_storage/hive_clear_service.dart';
import 'package:sona_mobile/core/local_storage/shared_preferences_helper.dart';
import 'package:sona_mobile/core/platform/network_info.dart';
import 'package:sona_mobile/core/platform/social_auth_service.dart';

import 'package:sona_mobile/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:sona_mobile/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';
import 'package:sona_mobile/features/auth/domain/entities/personality_analysis_entity.dart';
import 'package:sona_mobile/features/auth/domain/entities/token_entity.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

// Main implementation of authentication and user-related repository.
class AuthRepositoryImpl extends BaseRepository implements AuthRepository {
  // Constructor with required dependencies.
  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.localStorage,
    required this.sharedPreferencesHelper,
    required NetworkInfo networkInfo,
    required this.socialAuthService,
  }) : super(networkInfo);

  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;
  final AuthLocalStorage localStorage;
  final SharedPreferencesHelper sharedPreferencesHelper;
  final SocialAuthService socialAuthService;
  final _controller = StreamController<UserEntity?>();

  /// Stream of the current user, auto-login if token exists.
  @override
  Stream<UserEntity?> get user async* {
    // On start, check for a stored token to auto-login (simplified)
    final token = await localStorage.getAccessToken();
    if (token != null) {
      final result = await safeNetworkCall(() async {
        return remoteDataSource.getUserProfile();
      });

      yield result.fold<UserEntity?>(
        (failure) => null,
        (profile) => profile.toEntity(),
      );
    } else {
      yield null;
    }

    yield* _controller.stream;
  }

  /// Updates the user profile and emits the new user state.
  @override
  Future<Either<Failure, UserModel>> updateUserProfile({
    required Map<String, dynamic> data,
  }) async {
    return safeNetworkCall(() async {
      final updatedProfile = await remoteDataSource.updateUserProfile(data);
      _controller.add(updatedProfile.toEntity());
      return updatedProfile;
    });
  }

  /// Handles login with email or social provider.
  @override
  Future<Either<Failure, void>> login({
    required LoginType type,
    String? email,
    String? password,
    String? token,
  }) async {
    return safeNetworkCall(() async {
      if (type == LoginType.email) {
        await _handleLoginWithEmail(email!, password!);
      } else {
        await _handleLoginWithSocial(type: type);
      }
    });
  }

  /// Handles login with LinkedIn.
  @override
  Future<Either<Failure, void>> loginWithLinkedIn({
    required String token,
  }) async {
    return safeNetworkCall(() async {
      final response = await remoteDataSource.loginWithSocial(
        type: LoginType.linkedin,
        idToken: token,
      );
      await _handleSuccessfulLogin(
        response.user,
        response.token.accessToken,
        response.token.refreshToken,
      );
    });
  }

  /// Logs out the user, clears tokens and local data.
  @override
  Future<Either<Failure, void>> logout() async {
    return safeNetworkCall(() async {
      // Handle Logout API Network

      try {
        if (await localStorage.getAccessToken() != null) {
          await remoteDataSource.logout();
        }
      } catch (e) {
        // Handle or log the error if needed
        print('Logout API call failed');
      }

      // Clear all local data (Hive, SharedPreferences, SecureStorage)
      await HiveClearService.clearAllLocalData();

      // Update auth state
      _controller.add(null);
    });
  }

  /// Deletes the user account and clears all local data.
  @override
  Future<Either<Failure, void>> deleteAccount() async {
    return safeNetworkCall(() async {
      // Handle Delete Account API Network
      if (await localStorage.getAccessToken() != null) {
        await remoteDataSource.deleteAccount();
      }

      // Clear all local data (Hive, SharedPreferences, SecureStorage)
      await HiveClearService.clearAllLocalData();
      final sharedPreferencesHelper =
          BaseInjection.get<SharedPreferencesHelper>();
      await sharedPreferencesHelper.clearAll();

      // Update auth state
      _controller.add(null);
    });
  }

  /// Refreshes the authentication token.
  @override
  Future<Either<Failure, TokenEntity>> refreshToken() async {
    return safeNetworkCall(() async {
      final oldRefreshToken = await localStorage.getRefreshToken();
      if (oldRefreshToken == null || oldRefreshToken.isEmpty) {
        throw Exception('No refresh token available.');
      }
      final tokens = await remoteDataSource.refreshToken(oldRefreshToken);
      final newTokens = tokens.copyWith(
        refreshToken: tokens.refreshToken.isEmpty
            ? oldRefreshToken
            : tokens.refreshToken,
      );

      await localStorage.saveTokens(
        accessToken: newTokens.accessToken,
        refreshToken: newTokens.refreshToken,
      );

      return newTokens.toEntity();
    });
  }

  /// Handles login with email credentials.
  Future<void> _handleLoginWithEmail(String email, String password) async {
    final response = await remoteDataSource.loginWithEmail(
      email: email,
      password: password,
    );
    await _handleSuccessfulLogin(
      response.user,
      response.token.accessToken,
      response.token.refreshToken,
    );
  }

  /// Handles login with a social provider (Google/Apple).
  Future<void> _handleLoginWithSocial({required LoginType type}) async {
    final socialTokenResult = type == LoginType.google
        ? await socialAuthService.signInWithGoogle()
        : await socialAuthService.signInWithApple();

    return await socialTokenResult.fold(
      (failure) => throw AuthenticationFailure(message: failure.message),
      (idToken) async {
        final response = await remoteDataSource.loginWithSocial(
          type: type,
          idToken: idToken,
        );
        await _handleSuccessfulLogin(
          response.user,
          response.token.accessToken,
          response.token.refreshToken,
        );
      },
    );
  }

  /// Handles successful login, saves tokens and updates user state.
  Future<void> _handleSuccessfulLogin(
    UserModel user,
    String accessToken,
    String refreshToken,
  ) async {
    await localStorage.saveTokens(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    // User data from login already contains profile info
    _controller.add(user.toEntity());
  }

  // Profile-related methods implementation

  /// Gets the user profile from remote and caches it locally.
  @override
  Future<Either<Failure, UserEntity>> getUserProfile() async {
    return safeNetworkCall(() async {
      final profileModel = await remoteDataSource.getUserProfile();

      // Cache the profile locally
      await localDataSource.cacheProfile(profileModel);

      return profileModel.toEntity();
    });
  }

  /// Gets the cached user profile from local storage.
  @override
  Future<Either<Failure, UserEntity>> getCachedProfile() async {
    return safeLocalCall(() async {
      final cachedProfile = await localDataSource.getCachedProfile();

      if (cachedProfile == null) {
        throw const CacheFailure(message: 'No cached profile found');
      }

      return cachedProfile.toEntity();
    });
  }

  /// Caches the user profile locally.
  @override
  Future<Either<Failure, void>> cacheProfile(UserEntity profile) async {
    return safeLocalCall(() async {
      final profileModel = UserModel.fromEntity(profile);
      await localDataSource.cacheProfile(profileModel);
    });
  }

  /// Updates the user's profile image.
  @override
  Future<Either<Failure, String>> updateProfileImage(String imagePath) async {
    return safeNetworkCall(() async {
      return remoteDataSource.updateProfileImage(imagePath);
    });
  }

  /// Gets the count of incomplete personas for the user.
  @override
  Future<Either<Failure, int>> getIncompletePersonasCount() async {
    return safeNetworkCall(() async {
      return remoteDataSource.getIncompletePersonasCount();
    });
  }

  /// Performs personality analysis for the user.
  @override
  Future<Either<Failure, PersonalityAnalysisEntity>> personalityAnalysis({
    required String userId,
    required String linkedinUrl,
  }) {
    return safeNetworkCall(() async {
      return remoteDataSource.personalityAnalysis(
        userId: userId,
        linkedinUrl: linkedinUrl,
      );
    });
  }

  /// Saves behavioral factors for the user's personality.
  @override
  Future<Either<Failure, void>> personalitySaveFactors({
    required String userId,
    required Map<String, dynamic> behavioralFactors,
  }) {
    return safeNetworkCall(() async {
      return remoteDataSource.personalitySaveFactors(
        userId: userId,
        behavioralFactors: behavioralFactors,
      );
    });
  }

  /// Gets behavioral traits for the user's personality.
  @override
  Future<Either<Failure, Map<String, dynamic>>> personalityGetBehavioralTraits({
    required String userId,
  }) {
    return safeNetworkCall(() async {
      return remoteDataSource.personalityGetBehavioralTraits(
        userId: userId,
      );
    });
  }
}