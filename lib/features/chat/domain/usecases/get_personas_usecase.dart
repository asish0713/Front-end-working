import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/persona_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for getting a list of personas.
class GetPersonasUseCase extends BaseUseCase<List<PersonaEntity>, NoParams> {
  /// Creates a [GetPersonasUseCase].
  GetPersonasUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to get a list of personas.
  ///
  /// [params] is not used.
  ///
  /// Returns a [Future] of [Either] a [Failure] or a [List] of [PersonaEntity].
  @override
  Future<Either<Failure, List<PersonaEntity>>> call(NoParams params) {
    return repository.getPersonas();
  }
}
