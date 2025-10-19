import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

/// Use case for getting the count of incomplete personas
/// Handles the business logic for counting personas that are not fully configured
/// Returns Either&lt;Failure, int&gt; for error handling
class GetIncompletePersonasCountUseCase extends BaseUseCase<int, NoParams> {
  final ProfileRepository repository;

  GetIncompletePersonasCountUseCase(this.repository) : super();

  /// Counts incomplete personas from repository
  /// Returns the number of personas that need completion
  @override
  Future<Either<Failure, int>> call(NoParams params) async {
    return repository.getIncompletePersonasCount();
  }
}
