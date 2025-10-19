import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/entities/user_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

/// Use case for retrieving cached profile data from local storage
/// Handles the business logic for getting locally stored profile information
/// Returns Either&lt;Failure, ProfileEntity&gt; for error handling
class GetCachedProfileUseCase extends BaseUseCase<UserEntity, NoParams> {
  final ProfileRepository repository;

  GetCachedProfileUseCase(this.repository) : super();

  /// Retrieves cached user profile from local storage
  /// Returns locally stored user entity without API call
  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return repository.getCachedProfile();
  }
}
