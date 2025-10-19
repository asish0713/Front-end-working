import 'package:sona_mobile/core/presentation/base/base_state.dart';

abstract class ReviewState extends BaseState {
  const ReviewState();

  @override
  List<Object?> get props => [];
}

class ReviewInitial extends ReviewState {
  const ReviewInitial();
}

class ReviewFormState extends ReviewState {
  final int rating;
  final String title;
  final String comment;
  final bool isValid;

  const ReviewFormState({
    this.rating = 0,
    this.title = '',
    this.comment = '',
    this.isValid = false,
  });

  ReviewFormState copyWith({
    int? rating,
    String? title,
    String? comment,
    bool? isValid,
  }) {
    return ReviewFormState(
      rating: rating ?? this.rating,
      title: title ?? this.title,
      comment: comment ?? this.comment,
      isValid: isValid ?? this.isValid,
    );
  }

  @override
  List<Object> get props => [rating, title, comment, isValid];
}

class ReviewSubmitting extends ReviewState {
  final int rating;
  final String title;
  final String comment;

  const ReviewSubmitting({
    required this.rating,
    required this.title,
    required this.comment,
  });

  @override
  List<Object> get props => [rating, title, comment];
}

class ReviewSubmitted extends ReviewState {
  const ReviewSubmitted();
}

class ReviewError extends ReviewState {
  final String message;

  const ReviewError(this.message);

  @override
  List<Object> get props => [message];
}
