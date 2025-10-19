import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/persona_builder/domain/repositories/persona_draft_repository.dart';

/// Use case to get count of incomplete personas from cached persona drafts
class GetCachedIncompletePersonasCountUseCase
    extends BaseUseCase<int, NoParams> {
  final PersonaDraftRepository personaDraftRepository;

  GetCachedIncompletePersonasCountUseCase({
    required this.personaDraftRepository,
  }) : super();

  @override
  Future<Either<Failure, int>> call(NoParams params) async {
    try {
      final result = await personaDraftRepository.getAllDrafts();

      return result.fold(
        (failure) => Left(failure),
        (drafts) {
          return Right(drafts.length);
        },
      );
    } catch (e) {
      return Left(
        CacheFailure(
          message: 'Failed to get cached incomplete personas count: $e',
        ),
      );
    }
  }
}
