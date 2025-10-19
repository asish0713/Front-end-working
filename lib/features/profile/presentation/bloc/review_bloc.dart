import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:sona_mobile/core/presentation/base/base_bloc.dart';
import 'package:sona_mobile/features/profile/domain/entities/app_review_entity.dart';
import 'package:sona_mobile/features/profile/domain/usecases/submit_app_review_usecase.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/review_event.dart';
import 'package:sona_mobile/features/profile/presentation/bloc/review_state.dart';

class ReviewBloc extends BaseBloc<ReviewEvent, ReviewState> {
  final SubmitAppReviewUseCase submitAppReviewUseCase;

  ReviewBloc({
    required this.submitAppReviewUseCase,
  }) : super(const ReviewInitial()) {
    on<UpdateRatingEvent>(_onUpdateRating);
    on<UpdateTitleEvent>(_onUpdateTitle);
    on<UpdateCommentEvent>(_onUpdateComment);
    on<SubmitReviewEvent>(_onSubmitReview);
    on<ResetReviewEvent>(_onResetReview);

    // Initialize with empty form
    add(const ResetReviewEvent());
  }

  void _onUpdateRating(UpdateRatingEvent event, Emitter<ReviewState> emit) {
    if (state is ReviewFormState) {
      final currentState = state as ReviewFormState;
      final newState = currentState.copyWith(
        rating: event.rating,
        isValid: event.rating > 0,
      );
      emit(newState);
    }
  }

  void _onUpdateTitle(UpdateTitleEvent event, Emitter<ReviewState> emit) {
    if (state is ReviewFormState) {
      final currentState = state as ReviewFormState;
      final newState = currentState.copyWith(
        title: event.title,
        isValid: currentState.rating > 0,
      );
      emit(newState);
    }
  }

  void _onUpdateComment(UpdateCommentEvent event, Emitter<ReviewState> emit) {
    if (state is ReviewFormState) {
      final currentState = state as ReviewFormState;
      final newState = currentState.copyWith(
        comment: event.comment,
        isValid: currentState.rating > 0,
      );
      emit(newState);
    }
  }

  Future<void> _onSubmitReview(
    SubmitReviewEvent event,
    Emitter<ReviewState> emit,
  ) async {
    if (state is ReviewFormState) {
      final currentState = state as ReviewFormState;

      if (!currentState.isValid) {
        emit(const ReviewError('Please provide a rating'));
        return;
      }

      emit(
        ReviewSubmitting(
          rating: currentState.rating,
          title: currentState.title,
          comment: currentState.comment,
        ),
      );

      try {
        final deviceInfo = await _getDeviceInfo();

        final review = AppReviewEntity(
          rating: currentState.rating,
          title: currentState.title.isNotEmpty ? currentState.title : null,
          comment: currentState.comment.isNotEmpty
              ? currentState.comment
              : null,
          appVersion: '1.0.0', // Hardcoded from pubspec.yaml
          device: deviceInfo,
        );

        final result = await submitAppReviewUseCase(
          SubmitAppReviewParams(review: review),
        );

        result.fold(
          (failure) => emit(ReviewError(failure.message)),
          (_) => emit(const ReviewSubmitted()),
        );
      } catch (e) {
        emit(ReviewError('Failed to submit review: ${e.toString()}'));
      }
    }
  }

  void _onResetReview(ResetReviewEvent event, Emitter<ReviewState> emit) {
    emit(const ReviewFormState());
  }

  Future<DeviceInfoEntity> _getDeviceInfo() async {
    try {
      // Device info simplified - custom keyboard data source removed
      final deviceModel = Platform.isIOS ? 'iOS Device' : 'Android Device';
      final osVersion = Platform.isIOS ? 'iOS' : 'Android';
      final locale = Platform.localeName;

      return DeviceInfoEntity(
        deviceModel: deviceModel,
        osVersion: osVersion,
        locale: locale,
      );
    } catch (e) {
      // Fallback to basic info if keyboard data source fails
      final deviceModel = Platform.isIOS ? 'iPhone' : 'Android Device';
      final osVersion = Platform.isIOS ? 'iOS' : 'Android';
      final locale = Platform.localeName;

      return DeviceInfoEntity(
        deviceModel: deviceModel,
        osVersion: osVersion,
        locale: locale,
      );
    }
  }
}
