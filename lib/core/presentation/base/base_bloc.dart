import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/presentation/base/base_state.dart';

/// Base class for all events in a BLoC.
///
/// Extends [Equatable] for value comparison and equality checks.
abstract class BaseEvent extends Equatable {
  const BaseEvent();

  @override
  List<Object?> get props => [];
}

/// Base BLoC class that provides common functionality for error handling,
/// safe state emission, and event addition.
///
/// [Event] must extend [BaseEvent], and [State] must extend [BaseState].
abstract class BaseBloc<Event extends BaseEvent, State extends BaseState>
    extends Bloc<Event, State> {
  /// Creates a [BaseBloc] with the given [initialState].
  BaseBloc(super.initialState);

  /// Handles a [Failure] by logging it.
  ///
  /// Override this method to implement custom error handling.
  void handleError(Failure failure, Emitter<State> emit) {
    debugPrint('Error in $runtimeType: ${failure.message}');
  }

  // Note: Use emit() directly within event handlers instead of safeEmit

  /// Safely adds an [event] if the BLoC is not closed.
  void safeAdd(Event event) {
    if (!isClosed) add(event);
  }

  /// Returns the current state safely, catching any errors.
  State? get currentStateSafe {
    try {
      return state;
    } catch (e) {
      debugPrint('Error getting current state: $e');
      return null;
    }
  }
}

/// Base BLoC class for use cases with a `CompleteState` holding data of type [T].
///
/// Provides convenient helpers for managing loading, error, and success states.
abstract class BaseCompleteBloc<Event extends BaseEvent, T>
    extends BaseBloc<Event, CompleteState<T>> {
  /// Creates a [BaseCompleteBloc] with the given [initialState].
  BaseCompleteBloc(CompleteState<T> initialState) : super(initialState);

  /// Updates the current state with new values using [copyWith].
  void updateState(
    Emitter<CompleteState<T>> emit, {
    bool? isLoading,
    String? loadingMessage,
    String? errorMessage,
    String? errorCode,
    T? data,
  }) {
    emit(
      state.copyWith(
        isLoading: isLoading,
        loadingMessage: loadingMessage,
        errorMessage: errorMessage,
        errorCode: errorCode,
        data: data,
      ),
    );
  }

  /// Sets the loading state with an optional [message].
  void setLoading(
    bool loading,
    Emitter<CompleteState<T>> emit, {
    String? message,
  }) =>
      updateState(emit, isLoading: loading, loadingMessage: message);

  /// Sets an error state with optional [message] and [code].
  void setError(
    String? message,
    Emitter<CompleteState<T>> emit, {
    String? code,
  }) =>
      updateState(emit, errorMessage: message, errorCode: code);

  /// Sets the current [data] in the state.
  void setData(T? data, Emitter<CompleteState<T>> emit) =>
      updateState(emit, data: data);

  /// Emits a loading state with an optional [message].
  void showLoading(Emitter<CompleteState<T>> emit, {String? message}) =>
      emit(CompleteState<T>.loading(message));

  /// Hides the loading state.
  void hideLoading(Emitter<CompleteState<T>> emit) => setLoading(false, emit);

  /// Clears any error state.
  void clearError(Emitter<CompleteState<T>> emit) => setError(null, emit);

  /// Clears the current data.
  void clearData(Emitter<CompleteState<T>> emit) => setData(null, emit);

  /// Resets the state to an empty state.
  void reset(Emitter<CompleteState<T>> emit) => emit(CompleteState<T>.empty());

  /// Handles successful operation by updating the state with [data].
  void handleSuccess(T data, Emitter<CompleteState<T>> emit) =>
      emit(CompleteState<T>.success(data));

  /// Handles error state with [message] and optional [code].
  void handleErrorState(
    String message,
    Emitter<CompleteState<T>> emit, {
    String? code,
  }) =>
      emit(CompleteState<T>.error(message, code: code));

  /// Overrides [handleError] to also emit an error state.
  @override
  void handleError(Failure failure, Emitter<CompleteState<T>> emit) {
    super.handleError(failure, emit);
    handleErrorState(failure.message, emit);
  }

  /// Shortcut to handle a [Failure] by emitting an error state.
  void handleFailure(Failure failure, Emitter<CompleteState<T>> emit) =>
      handleErrorState(failure.message, emit);

  /// Convenience getters for state information.
  T? get currentData => state.data;
  bool get isLoading => state.isLoading;
  bool get hasError => state.hasError;
  bool get hasData => state.hasData;
  bool get isInLoadingState => state.isInLoadingState;
  bool get isInErrorState => state.isInErrorState;
  bool get isInSuccessState => state.isInSuccessState;
  bool get isInEmptyState => state.isInEmptyState;
}
