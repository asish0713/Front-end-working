import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for fetching a user's behavioral traits from personality analysis.
///
/// - Takes [PersonalityGetBehavioralTraitsParams] (requires only `userId`).
/// - Returns a `Map<String, dynamic>` that represents the traits.
/// - Handles errors via [Either<Failure, Map<String, dynamic>>].
/// - Delegates actual logic to [AuthRepository.personalityGetBehavioralTraits].
class PersonalityGetBehavioralTraitsUsecase
    extends BaseUseCase<Map<String, dynamic>, PersonalityGetBehavioralTraitsParams> {
  final AuthRepository repository;

  PersonalityGetBehavioralTraitsUsecase({required this.repository}) : super();

  /// Executes the use case.
  /// Returns:
  /// - [Failure] if request fails
  /// - [Map<String, dynamic>] containing behavioral traits if successful
  @override
  Future<Either<Failure, Map<String, dynamic>>> call(
    PersonalityGetBehavioralTraitsParams params,
  ) {
    return repository.personalityGetBehavioralTraits(
      userId: params.userId,
    );
  }
}

/// Parameters required for [PersonalityGetBehavioralTraitsUsecase].
///
/// - [userId]: the ID of the user whose behavioral traits will be retrieved.
/// - Extends [Equatable] for easier equality comparison (useful for Bloc).
class PersonalityGetBehavioralTraitsParams extends Equatable {
  final String userId;

  const PersonalityGetBehavioralTraitsParams({
    required this.userId,
  });

  @override
  List<Object?> get props => [userId];
}
