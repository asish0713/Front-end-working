import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/profile/domain/entities/invitee_entity.dart';
import 'package:sona_mobile/features/profile/domain/repositories/profile_repository.dart';

class GetInviteeListUseCase
    implements BaseUseCase<InviteeListEntity, NoParams> {
  final ProfileRepository repository;

  GetInviteeListUseCase(this.repository);

  @override
  Future<Either<Failure, InviteeListEntity>> call(NoParams params) async {
    return repository.getInviteeList();
  }
}
