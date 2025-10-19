import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/auth/domain/entities/personality_analysis_entity.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for running a personality analysis for a user.
///
/// - Takes [PersonalityAnalysisParams] as input (requires `userId` and `linkedinUrl`).
/// - Returns a [PersonalityAnalysisEntity] wrapped in [Either] to handle failures gracefully.
/// - Delegates the actual logic to [AuthRepository.personalityAnalysis].
class PersonalityAnalysisUsecase
    extends BaseUseCase<PersonalityAnalysisEntity, PersonalityAnalysisParams> {
  final AuthRepository repository;

  PersonalityAnalysisUsecase({required this.repository}) : super();

  /// Executes the personality analysis.
  /// Returns:
  /// - [Failure] if something goes wrong
  /// - [PersonalityAnalysisEntity] if successful
  @override
  Future<Either<Failure, PersonalityAnalysisEntity>> call(
    PersonalityAnalysisParams params,
  ) async {
    return repository.personalityAnalysis(
      userId: params.userId,
      linkedinUrl: params.linkedinUrl,
    );
  }
}

/// Input parameters for [PersonalityAnalysisUsecase].
///
/// - [userId]: the ID of the user.
/// - [linkedinUrl]: LinkedIn profile URL used for analysis.
/// - Extends [Equatable] for easy comparison (useful in Bloc events/states).
class PersonalityAnalysisParams extends Equatable {
  final String userId;
  final String linkedinUrl;

  const PersonalityAnalysisParams({
    required this.userId,
    required this.linkedinUrl,
  });

  @override
  List<Object?> get props => [userId, linkedinUrl];
}
