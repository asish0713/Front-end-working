import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for logging in with LinkedIn.
/// 
/// - Extends [BaseUseCase] with `void` as success type and [LoginLinkedInParams] as input.
/// - Delegates the actual login process to the [AuthRepository].
class LoginLinkedInUseCase extends BaseUseCase<void, LoginLinkedInParams> {
  final AuthRepository repository;

  LoginLinkedInUseCase({required this.repository}) : super();

  /// Executes LinkedIn login using the given [params].
  /// Returns:
  /// - [Failure] if login fails
  /// - `void` if login is successful
  @override
  Future<Either<Failure, void>> call(LoginLinkedInParams params) async {
    return repository.loginWithLinkedIn(token: params.token);
  }
}

/// Parameters required for [LoginLinkedInUseCase].
/// 
/// - Currently only requires a [token] string received from LinkedIn OAuth.
/// - Extends [Equatable] for easier comparisons and to support Bloc state management.
class LoginLinkedInParams extends Equatable {
  final String token;

  const LoginLinkedInParams({required this.token});

  @override
  List<Object?> get props => [token];
}
