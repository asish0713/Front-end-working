import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for disliking a feedback.
class DislikeFeedbackUsecase
    extends BaseUseCase<void, DislikeFeedbackUsecaseParams> {
  /// Creates a [DislikeFeedbackUsecase].
  DislikeFeedbackUsecase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to dislike a feedback.
  ///
  /// [params] is the parameters for disliking a feedback.
  ///
  /// Returns a [Future] of [Either] a [Failure] or void.
  @override
  Future<Either<Failure, void>> call(
    DislikeFeedbackUsecaseParams params,
  ) async {
    return repository.dislikeFeedback(
      outputId: params.outputId,
      additionalFeedback: params.additionalFeedback,
      reasons: params.reasons,
    );
  }
}

/// Parameters for the [DislikeFeedbackUsecase].
class DislikeFeedbackUsecaseParams extends Equatable {
  /// Creates a new [DislikeFeedbackUsecaseParams] instance.
  const DislikeFeedbackUsecaseParams({
    required this.outputId,
    required this.additionalFeedback,
    required this.reasons,
  });

  /// The ID of the output to dislike.
  final String outputId;

  /// Additional feedback provided by the user.
  final String additionalFeedback;

  /// The reason for disliking the feedback.
  final List<String> reasons;

  @override
  List<Object> get props => [outputId, additionalFeedback, reasons];
}
