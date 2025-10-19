import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/data/models/tone/tone_model.dart';
import 'package:sona_mobile/features/chat/domain/entities/tone_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for adding a tone.
class AddToneUseCase extends BaseUseCase<ToneEntity, AddToneParams> {
  /// Creates an [AddToneUseCase].
  AddToneUseCase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to add a tone.
  ///
  /// [params] is the parameters for adding a tone.
  ///
  /// Returns a [Future] of [Either] a [Failure] or [ToneEntity].
  @override
  Future<Either<Failure, ToneEntity>> call(AddToneParams params) {
    return repository.addTone(params.tone);
  }
}

/// Parameters for the [AddToneUseCase].
class AddToneParams extends Equatable {
  /// Creates a new [AddToneParams] instance.
  const AddToneParams({required this.tone});

  /// The tone to add.
  final ToneModel tone;

  @override
  List<Object?> get props => [tone];
}
