import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_data.dart';
import 'package:sona_mobile/features/onboarding/domain/entities/assessment_result.dart';
import 'package:sona_mobile/features/onboarding/domain/services/assessment_service.dart';

// Events
abstract class AssessmentEvent extends Equatable {
  const AssessmentEvent();

  @override
  List<Object?> get props => [];
}

class LoadAssessmentResults extends AssessmentEvent {
  final String userId;

  const LoadAssessmentResults({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class SubmitAssessment extends AssessmentEvent {
  final List<AssessmentResult> answers;
  final String userId;

  const SubmitAssessment({
    required this.answers,
    required this.userId,
  });

  @override
  List<Object?> get props => [answers, userId];
}

class RefreshAssessmentResults extends AssessmentEvent {
  final String userId;

  const RefreshAssessmentResults({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class CheckAssessmentStatus extends AssessmentEvent {
  final String userId;

  const CheckAssessmentStatus({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class ClearAssessmentResults extends AssessmentEvent {
  final String userId;

  const ClearAssessmentResults({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class LoadCachedResults extends AssessmentEvent {
  final String userId;

  const LoadCachedResults({required this.userId});

  @override
  List<Object?> get props => [userId];
}

// States
abstract class AssessmentState extends Equatable {
  const AssessmentState();

  @override
  List<Object?> get props => [];
}

class AssessmentInitial extends AssessmentState {}

class AssessmentLoading extends AssessmentState {}

class AssessmentSubmitting extends AssessmentState {}

class AssessmentResultsLoaded extends AssessmentState {
  final AssessmentData data;
  final bool isFromCache;

  const AssessmentResultsLoaded({
    required this.data,
    this.isFromCache = false,
  });

  @override
  List<Object?> get props => [data, isFromCache];
}

class AssessmentSubmitted extends AssessmentState {
  final AssessmentData data;

  const AssessmentSubmitted({required this.data});

  @override
  List<Object?> get props => [data];
}

class AssessmentStatusLoaded extends AssessmentState {
  final bool hasCompleted;

  const AssessmentStatusLoaded({required this.hasCompleted});

  @override
  List<Object?> get props => [hasCompleted];
}

class AssessmentCleared extends AssessmentState {}

class AssessmentError extends AssessmentState {
  final String message;
  final bool canRetry;

  const AssessmentError({
    required this.message,
    this.canRetry = true,
  });

  @override
  List<Object?> get props => [message, canRetry];
}

class AssessmentEmpty extends AssessmentState {
  final String message;

  const AssessmentEmpty({
    this.message = 'No assessment results found',
  });

  @override
  List<Object?> get props => [message];
}

// BLoC
class AssessmentBloc extends Bloc<AssessmentEvent, AssessmentState> {
  final AssessmentService _assessmentService;

  AssessmentBloc({required AssessmentService assessmentService})
      : _assessmentService = assessmentService,
        super(AssessmentInitial()) {
    on<LoadAssessmentResults>(_onLoadAssessmentResults);
    on<SubmitAssessment>(_onSubmitAssessment);
    on<RefreshAssessmentResults>(_onRefreshAssessmentResults);
    on<CheckAssessmentStatus>(_onCheckAssessmentStatus);
    on<ClearAssessmentResults>(_onClearAssessmentResults);
    on<LoadCachedResults>(_onLoadCachedResults);
  }

  Future<void> _onLoadAssessmentResults(
    LoadAssessmentResults event,
    Emitter<AssessmentState> emit,
  ) async {
    emit(AssessmentLoading());

    try {
      final data = await _assessmentService.getAssessmentResults(
        userId: event.userId,
      );
      
      if (data != null) {
        emit(AssessmentResultsLoaded(data: data));
      } else {
        emit(AssessmentEmpty());
      }
    } catch (e) {
      // Try to load cached results if API fails
      try {
        final cachedData = await _assessmentService.getCachedResults(
          userId: event.userId,
        );
        if (cachedData != null) {
          emit(AssessmentResultsLoaded(
            data: cachedData,
            isFromCache: true,
          ));
        } else {
          emit(AssessmentEmpty());
        }
      } catch (cacheError) {
        emit(AssessmentError(
          message: 'Failed to load assessment results: $e',
        ));
      }
    }
  }

  Future<void> _onSubmitAssessment(
    SubmitAssessment event,
    Emitter<AssessmentState> emit,
  ) async {
    emit(AssessmentSubmitting());

    try {
      // Validate answers before submission
      if (!_assessmentService.validateAssessmentAnswers(event.answers)) {
        emit(const AssessmentError(
          message: 'Invalid assessment answers. Please review your responses.',
          canRetry: false,
        ));
        return;
      }

      final data = await _assessmentService.submitAssessment(
        answers: event.answers,
        userId: event.userId,
      );
      emit(AssessmentSubmitted(data: data));
    } catch (e) {
      emit(AssessmentError(
        message: 'Failed to submit assessment: $e',
      ));
    }
  }

  Future<void> _onRefreshAssessmentResults(
    RefreshAssessmentResults event,
    Emitter<AssessmentState> emit,
  ) async {
    // Don't show loading for refresh to maintain current UI state
    try {
      final data = await _assessmentService.getAssessmentResults(
        userId: event.userId,
      );
      
      if (data != null) {
        emit(AssessmentResultsLoaded(data: data));
      } else {
        emit(AssessmentEmpty());
      }
    } catch (e) {
      emit(AssessmentError(
        message: 'Failed to refresh results: $e',
      ));
    }
  }

  Future<void> _onCheckAssessmentStatus(
    CheckAssessmentStatus event,
    Emitter<AssessmentState> emit,
  ) async {
    emit(AssessmentLoading());

    try {
      final hasCompleted = await _assessmentService.hasCompletedAssessment(
        userId: event.userId,
      );
      emit(AssessmentStatusLoaded(hasCompleted: hasCompleted));
    } catch (e) {
      emit(AssessmentError(
        message: 'Failed to check assessment status: $e',
      ));
    }
  }

  Future<void> _onClearAssessmentResults(
    ClearAssessmentResults event,
    Emitter<AssessmentState> emit,
  ) async {
    emit(AssessmentLoading());

    try {
      await _assessmentService.retakeAssessment(userId: event.userId);
      emit(AssessmentCleared());
    } catch (e) {
      emit(AssessmentError(
        message: 'Failed to clear assessment results: $e',
      ));
    }
  }

  Future<void> _onLoadCachedResults(
    LoadCachedResults event,
    Emitter<AssessmentState> emit,
  ) async {
    emit(AssessmentLoading());

    try {
      final cachedData = await _assessmentService.getCachedResults(
        userId: event.userId,
      );
      if (cachedData != null) {
        emit(AssessmentResultsLoaded(
          data: cachedData,
          isFromCache: true,
        ));
      } else {
        emit(const AssessmentEmpty(
          message: 'No cached assessment results found',
        ));
      }
    } catch (e) {
      emit(AssessmentError(
        message: 'Failed to load cached results: $e',
      ));
    }
  }
}