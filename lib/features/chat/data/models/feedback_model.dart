import 'package:sona_mobile/features/chat/domain/entities/feedback_entity.dart';

/// A data model for feedback, extending [FeedbackEntity].
///
/// This model represents feedback on a specific chat output,
/// including like/dislike counts and total feedback.
class FeedbackModel extends FeedbackEntity {
  /// Creates a [FeedbackModel].
  ///
  /// - [outputId]: The ID of the chat output this feedback belongs to.
  /// - [likesCount]: Number of likes for this output.
  /// - [dislikesCount]: Number of dislikes for this output.
  /// - [totalFeedbackCount]: Total number of feedback items received.
  const FeedbackModel({
    required super.outputId,
    required super.likesCount,
    required super.dislikesCount,
    required super.totalFeedbackCount,
  });

  /// Creates a [FeedbackModel] instance from a JSON map.
  ///
  /// Expects the following keys in [json]:
  /// - `outputId` (String): The output identifier.
  /// - `likesCount` (int): Count of likes.
  /// - `dislikesCount` (int): Count of dislikes.
  /// - `totalFeedbackCount` (int): Total feedback count.
  factory FeedbackModel.fromJson(Map<String, dynamic> json) {
    return FeedbackModel(
      outputId: json['outputId'] as String,
      likesCount: json['likesCount'] as int,
      dislikesCount: json['dislikesCount'] as int,
      totalFeedbackCount: json['totalFeedbackCount'] as int,
    );
  }

  /// Returns a string representation of the [FeedbackModel].
  ///
  /// Example:
  /// ```
  /// FeedbackModel(outputId: "abc123", likesCount: 5, dislikesCount: 2, totalFeedbackCount: 7)
  /// ```
  @override
  String toString() {
    return 'FeedbackModel(outputId: $outputId, likesCount: $likesCount, dislikesCount: $dislikesCount, totalFeedbackCount: $totalFeedbackCount)';
  }
}
