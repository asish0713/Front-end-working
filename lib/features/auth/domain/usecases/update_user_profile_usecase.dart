import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/auth/domain/repositories/auth_repository.dart';

/// Use case for updating the user profile.
///
/// - Takes a map of profile data (e.g., name, bio, etc.).
/// - Returns a [Failure] on error.
class UpdateUserProfileUsecase
    extends BaseUseCase<void, UpdateUserProfileParams> {
  final AuthRepository repository;
  UpdateUserProfileUsecase({required this.repository}) : super();

  @override
  Future<Either<Failure, void>> call(UpdateUserProfileParams params) async {
    return repository.updateUserProfile(data: params.data);
  }
}

class UpdateUserProfileParams extends Equatable {
  final Map<String, dynamic> data;

  const UpdateUserProfileParams({required this.data});

  @override
  List<Object?> get props => [data];
}
