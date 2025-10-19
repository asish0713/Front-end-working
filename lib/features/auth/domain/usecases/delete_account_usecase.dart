import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for deleting the current user account.
/// 
/// - Implements [BaseUseCase] with a return type of `void` and no input parameters (`NoParams`).
/// - Delegates the actual deletion logic to the [AuthRepository].
class DeleteAccountUseCase extends BaseUseCase<void, NoParams> {
  final AuthRepository repository;

  /// Requires an [AuthRepository] instance (injected via constructor).
  DeleteAccountUseCase({required this.repository}) : super();

  /// Executes the use case.
  /// Calls [repository.deleteAccount] and returns either:
  /// - [Failure] if something goes wrong
  /// - `void` if successful
  @override
  Future<Either<Failure, void>> call(NoParams params) {
    return repository.deleteAccount();
  }
}
