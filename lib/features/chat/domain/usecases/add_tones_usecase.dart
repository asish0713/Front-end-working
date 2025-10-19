import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for adding multiple tones.
class AddTonesUseCase extends BaseUseCase<void, AddTonesParams> {
  /// Creates an [AddTonesUseCase].
  AddTonesUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to add multiple tones.
  ///
  /// [params] is the parameters for adding multiple tones.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(AddTonesParams params) {
    return repository.addTones(params.tones);
  }
}

/// Parameters for the [AddTonesUseCase].
class AddTonesParams extends Equatable {
  /// Creates a new [AddTonesParams] instance.
  const AddTonesParams({required this.tones});

  /// The list of tones to add.
  final List<ToneModel> tones;

  @override
  List<Object?> get props => [tones];
}
