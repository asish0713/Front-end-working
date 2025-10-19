import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for saving a user's personality behavioral factors.
///
/// - Takes [PersonalitySaveFactorsParams] (requires `userId` and `behavioralFactors`).
/// - Returns `Either<Failure, void>` → success/failure only (no value).
/// - Delegates the actual save logic to [AuthRepository.personalitySaveFactors].
class PersonalitySaveFactorsUsecase
    extends BaseUseCase<void, PersonalitySaveFactorsParams> {
  final AuthRepository repository;

  PersonalitySaveFactorsUsecase({required this.repository}) : super();

  /// Executes the save action.
  /// Returns:
  /// - [Failure] if saving fails
  /// - `void` if successful
  @override
  Future<Either<Failure, void>> call(
    PersonalitySaveFactorsParams params,
  ) {
    return repository.personalitySaveFactors(
      userId: params.userId,
      behavioralFactors: params.behavioralFactors,
    );
  }
}

/// Input parameters for [PersonalitySaveFactorsUsecase].
///
/// - [userId]: the ID of the user whose factors are being saved.
/// - [behavioralFactors]: a map containing behavioral factor keys & values.
/// - Extends [Equatable] for comparison (important for Bloc).
class PersonalitySaveFactorsParams extends Equatable {
  final String userId;
  final Map<String, dynamic> behavioralFactors;

  const PersonalitySaveFactorsParams({
    required this.userId,
    required this.behavioralFactors,
  });

  @override
  List<Object?> get props => [userId, behavioralFactors];
}
