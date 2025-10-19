import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';

import 'package:sona_mobile/features/profile/domain/entities/invite_response_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class InviteContactUseCase
    implements BaseUseCase<InviteResponseEntity, InviteContactParams> {
  final ProfileRepository repository;

  InviteContactUseCase(this.repository);

  @override
  Future<Either<Failure, InviteResponseEntity>> call(
    InviteContactParams params,
  ) async {
    return await repository.inviteContact(
      contactType: params.contactType,
      contactValue: params.contactValue,
    );
  }
}

class InviteContactParams {
  final String contactType;
  final String contactValue;

  InviteContactParams({
    required this.contactType,
    required this.contactValue,
  });
}
