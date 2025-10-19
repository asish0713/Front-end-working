import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for getting a list of tones.
class GetTonesUseCase extends BaseUseCase<List<ToneEntity>, NoParams> {
  /// Creates a [GetTonesUseCase].
  GetTonesUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to get a list of tones.
  ///
  /// [params] is not used.
  ///
  /// Returns a [Future] of [Either] a [Failure] or a [List] of [ToneEntity].
  @override
  Future<Either<Failure, List<ToneEntity>>> call(NoParams params) {
    return repository.getTones();
  }
}
