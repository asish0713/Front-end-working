import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

/// Use case for retrieving user profile data from API
/// Handles the business logic for fetching user profile information
/// Returns Either&lt;Failure, UserEntity&gt; for error handling
class GetProfileUseCase extends BaseUseCase<UserEntity, NoParams> {
  final ProfileRepository repository;

  GetProfileUseCase(this.repository) : super();

  /// Fetches user profile from API
  /// Returns fresh user data from remote server
  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return repository.getProfile();
  }
}
