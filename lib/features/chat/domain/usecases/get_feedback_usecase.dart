import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/base_usecase.dart';
import 'package:sona_mobile/features/chat/domain/entities/feedback_entity.dart';
import 'package:sona_mobile/features/chat/domain/repositories/chat_repository.dart';

/// A use case for getting feedback.
class GetFeedbackUsecase
    extends BaseUseCase<FeedbackEntity, GetFeedbackParams> {
  /// Creates a [GetFeedbackUsecase].
  GetFeedbackUsecase({required this.repository}) : super();

  /// The repository for chat-related operations.
  final ChatRepository repository;

  /// Calls the usecase to get feedback.˝
  ///
  /// [params] is the parameters for getting feedback.
  ///
  /// Returns a [Future] of [Either] a [Failure] or [FeedbackEntity].
  @override
  Future<Either<Failure, FeedbackEntity>> call(GetFeedbackParams params) async {
    return repository.getFeedback(outputId: params.outputId);
  }
}

/// Parameters for the [GetFeedbackUsecase].
class GetFeedbackParams extends Equatable {
  /// Creates a new [GetFeedbackParams] instance.
  const GetFeedbackParams({required this.outputId});

  /// The ID of the output to get feedback for.
  final String outputId;

  @override
  List<Object> get props => [outputId];
}
