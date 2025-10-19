import 'package:equatable/equatable.dart';

/// Represents a feedback entity.
class FeedbackEntity extends Equatable {
  /// Creates a [FeedbackEntity].
  const FeedbackEntity({
    required this.outputId,
    required this.likesCount,
    required this.dislikesCount,
    required this.totalFeedbackCount,
  });

  /// The ID of the output this feedback is for.
  final String outputId;

  /// The number of likes for this feedback.
  final int likesCount;

  /// The number of dislikes for this feedback.
  final int dislikesCount;

  /// The total number of feedback entries for this output.
  final int totalFeedbackCount;

  /// Returns true if the feedback has been liked.
  bool get isLike => likesCount > 0;

  /// Returns true if the feedback has been disliked.
  bool get isDisLike => dislikesCount > 0;

  @override
  List<Object?> get props => [
    outputId,
    likesCount,
    dislikesCount,
    totalFeedbackCount,
  ];

  @override
  String toString() {
    return 'FeedbackEntity(outputId: $outputId, likesCount: $likesCount, dislikesCount: $dislikesCount, totalFeedbackCount: $totalFeedbackCount, isLike: $isLike, isDisLike: $isDisLike)';
  }
}
