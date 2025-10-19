import 'package:equatable/equatable.dart';

/// Base class for all states in the application.
///
/// Extends [Equatable] for value comparison and equality checks.
abstract class BaseState extends Equatable {
  /// Creates a [BaseState] instance.
  const BaseState();

  @override
  List<Object?> get props => [];
}

/// Represents a complete state with loading, error, and data information.
///
/// Useful for BLoCs and forms to handle loading, success, error, and empty states
/// in a consistent manner.
class CompleteState<T> extends BaseState {
  /// Indicates if the state is currently loading.
  final bool isLoading;

  /// Optional message to show when loading.
  final String? loadingMessage;

  /// Optional error message.
  final String? errorMessage;

  /// Optional error code.
  final String? errorCode;

  /// Optional data associated with the state.
  final T? data;

  /// Creates a [CompleteState] instance.
  const CompleteState({
    this.isLoading = false,
    this.loadingMessage,
    this.errorMessage,
    this.errorCode,
    this.data,
  });

  // ==== Derived properties ====

  /// Returns `true` if the state contains data.
  bool get hasData => data != null;

  /// Returns `true` if the state has an error message.
  bool get hasError => errorMessage != null;

  /// Returns `true` if the state is currently loading.
  bool get isInLoadingState => isLoading;

  /// Returns `true` if the state has an error but is not loading.
  bool get isInErrorState => hasError && !isLoading;

  /// Returns `true` if the state has data and no error or loading.
  bool get isInSuccessState => hasData && !hasError && !isLoading;

  /// Returns `true` if the state is empty (no data, no error, not loading).
  bool get isInEmptyState => !hasData && !hasError && !isLoading;

  @override
  List<Object?> get props => [
        isLoading,
        loadingMessage,
        errorMessage,
        errorCode,
        data,
      ];

  static const _noValue = Object();

  /// Returns a copy of the state with updated values.
  ///
  /// The [data] parameter uses a sentinel to differentiate between
  /// explicitly passing `null` and leaving it unchanged.
  CompleteState<T> copyWith({
    bool? isLoading,
    String? loadingMessage,
    String? errorMessage,
    String? errorCode,
    Object? data = _noValue,
  }) {
    return CompleteState<T>(
      isLoading: isLoading ?? this.isLoading,
      loadingMessage: loadingMessage ?? this.loadingMessage,
      errorMessage: errorMessage ?? this.errorMessage,
      errorCode: errorCode ?? this.errorCode,
      data: data == _noValue ? this.data : data as T?,
    );
  }

  /// Returns an initial empty state.
  factory CompleteState.initial() => const CompleteState();

  /// Returns a loading state with an optional [message].
  factory CompleteState.loading([String? message]) => CompleteState(
        isLoading: true,
        loadingMessage: message,
      );

  /// Returns a success state containing [data].
  factory CompleteState.success(T data) => CompleteState(
        data: data,
      );

  /// Returns an error state with a [message] and optional error [code].
  factory CompleteState.error(String message, {String? code}) => CompleteState(
        errorMessage: message,
        errorCode: code,
      );

  /// Returns an empty state with no data or error.
  factory CompleteState.empty() => const CompleteState();
}
