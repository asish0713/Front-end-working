import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for logging out the currently authenticated user.
///
/// - Extends [BaseUseCase] with `void` as success type 
///   and [NoParams] since no input is needed.
/// - Delegates the actual logout logic to the [AuthRepository].
class LogoutUseCase extends BaseUseCase<void, NoParams> {
  final AuthRepository repository;

  LogoutUseCase({required this.repository}) : super();

  /// Executes the logout action.
  /// Returns:
  /// - [Failure] if logout fails
  /// - `void` if successful
  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.logout();
  }
}
