import 'dart:async';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for retrieving the current authentication status of the user.
///
/// - Instead of returning a one-time value, this use case exposes a [Stream]
///   of [UserEntity?].
/// - Emits:
///   - a [UserEntity] if the user is logged in,
///   - `null` if no user is authenticated.
/// - Useful for real-time updates of auth state across the app.
class GetAuthStatusUseCase {
  final AuthRepository repository;

  /// Requires [AuthRepository] instance (injected).
  GetAuthStatusUseCase({required this.repository});

  /// Returns a stream of the authentication state.
  /// 
  /// [NoParams] is used here just to keep the call signature consistent
  /// with other use cases in the codebase, even though no input is needed.
  Stream<UserEntity?> call(NoParams params) {
    return repository.user;
  }
}
