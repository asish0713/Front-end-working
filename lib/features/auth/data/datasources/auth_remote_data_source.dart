import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/constants/api_keys.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/data/base/base_data_source.dart';
import 'package:sona_mobile/features/auth/data/models/login_response_model.dart';
import 'package:sona_mobile/features/auth/data/models/personality_analysis_model.dart';
import 'package:sona_mobile/features/auth/data/models/token_model.dart';
import 'package:sona_mobile/features/auth/data/models/user_model.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Abstract data source for remote authentication-related API calls.
/// Defines methods for login, profile management, and personality analysis.
abstract class AuthRemoteDataSource {
  /// Login with email and password.
  Future<LoginResponseModel> loginWithEmail({
    required String email,
    required String password,
  });

  /// Login with social provider (Google, Apple, LinkedIn, Email).
  Future<LoginResponseModel> loginWithSocial({
    required LoginType type,
    required String idToken,
  });

  /// Refresh authentication token.
  Future<TokenModel> refreshToken(String refreshToken);

  /// Get user profile from remote API.
  Future<UserModel> getUserProfile();

  /// Update user profile with provided data.
  Future<UserModel> updateUserProfile(Map<String, dynamic> data);

  /// Logout the current user.
  Future<void> logout();

  /// Delete the current user account.
  Future<void> deleteAccount();

  /// Update the user's profile image.
  Future<String> updateProfileImage(String imagePath);

  /// Get count of incomplete personas.
  Future<int> getIncompletePersonasCount();

  /// Request personality analysis for a user.
  Future<PersonalityAnalysisModel> personalityAnalysis({
    required String userId,
    required String linkedinUrl,
  });

  /// Save behavioral factors for personality analysis.
  Future<void> personalitySaveFactors({
    required String userId,
    required Map<String, dynamic> behavioralFactors,
  });

  /// Get behavioral traits for a user.
  Future<Map<String, dynamic>> personalityGetBehavioralTraits({
    required String userId,
  });
}

/// Implementation of [AuthRemoteDataSource] using [BaseDataSource].
/// Handles all remote API calls for authentication and personality features.
class AuthRemoteDataSourceImpl extends BaseDataSource
    implements AuthRemoteDataSource {
  AuthRemoteDataSourceImpl({required BaseApiClient apiClient})
    : super(apiClient);

  /// Login with email and password.
  @override
  Future<LoginResponseModel> loginWithEmail({
    required String email,
    required String password,
  }) async {
    // Todo: Implement with login email
    final response = await postData<Map<String, dynamic>>(
      Endpoints.login,
      data: {'email': email, 'password': password},
      fromJson: (json) => json as Map<String, dynamic>,
    );

    final user = _parseUser(
      response[ApiKeys.data][ApiKeys.user] as Map<String, dynamic>,
    );
    final token = _parseUserToken(
      response[ApiKeys.data] as Map<String, dynamic>,
    );

    return LoginResponseModel(user: user, token: token);
  }

  /// Login with social provider.
  @override
  Future<LoginResponseModel> loginWithSocial({
    required LoginType type,
    required String idToken,
  }) async {
    final url = switch (type) {
      LoginType.google => Endpoints.authGoogle,
      LoginType.apple => Endpoints.authApple,
      LoginType.linkedin => Endpoints.authLinkedin,
      LoginType.email => Endpoints.authEmail,
    };

    final response = await postData<Map<String, dynamic>>(
      url,
      data: {'idToken': idToken},
      fromJson: (json) => json as Map<String, dynamic>,
    );

    final user = _parseUser(
      response[ApiKeys.data][ApiKeys.user] as Map<String, dynamic>,
    );
    final token = _parseUserToken(
      response[ApiKeys.data] as Map<String, dynamic>,
    );

    return LoginResponseModel(user: user, token: token);
  }

  /// Refresh authentication token.
  @override
  Future<TokenModel> refreshToken(String refreshToken) async {
    return postData<TokenModel>(
      Endpoints.refreshToken,
      data: {'refreshToken': refreshToken},
      fromJson: (json) =>
          _parseUserToken(json[ApiKeys.data] as Map<String, dynamic>),
    );
  }

  /// Get user profile from remote API.
  @override
  Future<UserModel> getUserProfile() => getData<UserModel>(
    Endpoints.info,
    fromJson: (json) => _parseUser(json[ApiKeys.user] as Map<String, dynamic>),
  );

  /// Logout the current user.
  @override
  Future<void> logout() async => postData<void>(Endpoints.logout);

  /// Delete the current user account.
  @override
  Future<void> deleteAccount() async =>
      deleteData<void>(Endpoints.deleteAccount);

  /// Helper to parse token from JSON.
  TokenModel _parseUserToken(Map<String, dynamic> json) =>
      TokenModel.fromJson(json);

  /// Helper to parse user from JSON.
  UserModel _parseUser(Map<String, dynamic> json) => UserModel.fromJson(json);

  /// Update user profile with provided data.
  @override
  Future<UserModel> updateUserProfile(Map<String, dynamic> data) {
    return patchData<UserModel>(
      Endpoints.info,
      data: data,
      fromJson: (json) =>
          _parseUser(json[ApiKeys.user] as Map<String, dynamic>),
    );
  }

  /// Update the user's profile image (not implemented).
  @override
  Future<String> updateProfileImage(String imagePath) async {
    // TODO: Implement multipart upload when available
    throw UnimplementedError('Profile image upload not implemented yet');
  }

  /// Get count of incomplete personas (not implemented).
  @override
  Future<int> getIncompletePersonasCount() async {
    // TODO: Implement when available
    throw UnimplementedError('Incomplete personas count not implemented yet');
  }

  /// Request personality analysis for a user.
  @override
  Future<PersonalityAnalysisModel> personalityAnalysis({
    required String userId,
    required String linkedinUrl,
  }) async {
    return postData<PersonalityAnalysisModel>(
      Endpoints.personalityAnalysis,
      data: {
        'userId': userId,
        'linkedinUrl': linkedinUrl,
      },
      fromJson: (json) => PersonalityAnalysisModel.fromJson(
        json[ApiKeys.personalityAnalysis] as Map<String, dynamic>,
      ),
    );
  }

  /// Save behavioral factors for personality analysis.
  @override
  Future<void> personalitySaveFactors({
    required String userId,
    required Map<String, dynamic> behavioralFactors,
  }) async => postData<void>(
    Endpoints.personalitySaveFactors,
    data: {
      'userId': userId,
      'behavioralFactors': behavioralFactors,
    },
  );

  /// Get behavioral traits for a user.
  @override
  Future<Map<String, dynamic>> personalityGetBehavioralTraits({
    required String userId,
  }) async => getData<Map<String, dynamic>>(
    Endpoints.personalityGetBehavioralTraits,
    queryParameters: {
      'userId': userId,
    },
    fromJson: (json) =>
        json[ApiKeys.data][ApiKeys.behavioralTraits] as Map<String, dynamic>,
  );
}