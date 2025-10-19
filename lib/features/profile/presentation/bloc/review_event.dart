import 'package:sona_mobile/core/presentation/base/base_bloc.dart';

abstract class ReviewEvent extends BaseEvent {
  const ReviewEvent();

  @override
  List<Object?> get props => [];
}

class UpdateRatingEvent extends ReviewEvent {
  final int rating;

  const UpdateRatingEvent(this.rating);

  @override
  List<Object> get props => [rating];
}

class UpdateTitleEvent extends ReviewEvent {
  final String title;

  const UpdateTitleEvent(this.title);

  @override
  List<Object> get props => [title];
}

class UpdateCommentEvent extends ReviewEvent {
  final String comment;

  const UpdateCommentEvent(this.comment);

  @override
  List<Object> get props => [comment];
}

class SubmitReviewEvent extends ReviewEvent {
  const SubmitReviewEvent();
}

class ResetReviewEvent extends ReviewEvent {
  const ResetReviewEvent();
}
