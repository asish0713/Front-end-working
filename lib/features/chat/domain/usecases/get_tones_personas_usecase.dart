import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/data/models/tone_persona_response_model.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// This use case is responsible for fetching the tones and personas from the repository.
class GetTonesPersonasUsecase
    extends BaseUseCase<TonePersonaResponseModel, NoParams> {
  /// Creates a [GetTonesPersonasUsecase].
  GetTonesPersonasUsecase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to get tones and personas.
  ///
  /// [params] is not used.
  ///
  /// Returns a [Future] of [Either] a [Failure] or [TonePersonaResponseModel].
  @override
  Future<Either<Failure, TonePersonaResponseModel>> call(NoParams params) {
    return repository.getTonesPersonas();
  }
}
