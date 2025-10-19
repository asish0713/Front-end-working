import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';

/// An abstract base class for all use cases in the application.
///
/// Provides a standard contract for executing a use case and returning
/// a result wrapped in an [Either] type from the `dartz` package, which
/// can contain either a [Failure] or the successful [Type] result.
///
/// [Type] is the return type of the use case on success, while [Params]
/// is the type of the input parameters required to execute the use case.
abstract class BaseUseCase<Type, Params> implements UseCase<Type, Params> {
  /// Default constructor for [BaseUseCase].
  BaseUseCase();

  /// Executes the use case with the given [params].
  ///
  /// Returns a [Future] that completes with an [Either] containing:
  /// - [Failure] on error, or
  /// - [Type] on success.
  @override
  Future<Either<Failure, Type>> call(Params params);
}
