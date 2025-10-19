import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:sona_mobile/core/error/failure.dart';

/// Generic contract for a use case in the application.
///
/// A use case represents a single unit of business logic. It takes
/// [Params] as input and returns a [Future] containing an [Either]
/// with a [Failure] on the left side in case of error, or [Type] on
/// the right side on success.
abstract class UseCase<Type, Params> {
  /// Executes the use case with the given [params].
  ///
  /// Returns a [Future] that completes with an [Either]:
  /// - [Failure] if the operation fails,
  /// - [Type] if the operation succeeds.
  Future<Either<Failure, Type>> call(Params params);
}

/// Represents an empty set of parameters for use cases that don't require any.
///
/// Can be used when a use case does not need any input parameters.
/// Implements [Equatable] for easy comparison.
class NoParams extends Equatable {
  @override
  List<Object> get props => [];
}
