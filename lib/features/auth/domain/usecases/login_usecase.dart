import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for logging in with multiple providers (email, Google, Apple, LinkedIn).
///
/// - Extends [BaseUseCase] with `void` as success type and [LoginParams] as input.
/// - Delegates the login logic to [AuthRepository.login].
class LoginUseCase extends BaseUseCase<void, LoginParams> {
  final AuthRepository repository;

  LoginUseCase({required this.repository}) : super();

  /// Executes login with the given [params].
  /// Returns:
  /// - [Failure] if login fails
  /// - `void` if login succeeds
  @override
  Future<Either<Failure, void>> call(LoginParams params) {
    return repository.login(
      type: params.type,
      email: params.email,
      password: params.password,
      token: params.token,
    );
  }
}

/// Parameters required for [LoginUseCase].
///
/// - [type] defines the login method (email, Google, Apple, LinkedIn).
/// - [email]/[password] are used for email login.
/// - [token] is used for third-party OAuth logins (Google, Apple, LinkedIn).
class LoginParams extends Equatable {
  final LoginType type;
  final String? email;
  final String? password;
  final String? token;

  const LoginParams({
    required this.type,
    this.email,
    this.password,
    this.token,
  });

  @override
  List<Object?> get props => [type, email, password, token];
}
