import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/entities/token_entity.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for refreshing authentication tokens.
///
/// - Returns a [TokenEntity] containing the new tokens if successful.
/// - Returns a [Failure] if the refresh fails (e.g., expired/invalid refresh token).
class RefreshTokenUseCase extends BaseUseCase<TokenEntity, NoParams> {
  final AuthRepository repository;

  RefreshTokenUseCase({required this.repository}) : super();

  @override
  Future<Either<Failure, TokenEntity>> call(NoParams params) {
    return repository.refreshToken();
  }
}
