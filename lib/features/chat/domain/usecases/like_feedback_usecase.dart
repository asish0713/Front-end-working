import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// Usecase for liking a feedback.
class LikeFeedbackUsecase extends BaseUseCase<void, LikeFeedbackParams> {

  /// Creates a new instance of [LikeFeedbackUsecase].
  ///
  /// [repository] is the repository for chat-related operations.
  LikeFeedbackUsecase({required this.repository}) : super();
  
  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to like a feedback.
  ///
  /// [params] is the parameters for liking a feedback.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(LikeFeedbackParams params) async {
    return repository.likeFeedback(outputId: params.outputId);
  }
}

/// Parameters for liking a feedback.
class LikeFeedbackParams extends Equatable {

  /// Creates a new instance of [LikeFeedbackParams].
  ///
  /// [outputId] is the ID of the output to like.
  const LikeFeedbackParams({required this.outputId});
  /// The ID of the output to like.
  final String outputId;

  @override
  List<Object> get props => [outputId];
}