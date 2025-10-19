import 'package:dartz/dartz.dart';
import 'package:sona_mobile/core/error/exceptions.dart';
import 'package:sona_mobile/core/error/failure.dart';
import 'package:sona_mobile/core/platform/network_info.dart';

/// This file defines the `BaseRepository` class, an abstract class that serves as a foundation for repositories in the data layer.
/// It provides common functionality for handling network connectivity, error handling, and wrapping data operations in a way that is safe and robust.
/// This class is designed to be extended by specific repository implementations.
///
/// An abstract class that provides a base for repositories.
/// It includes methods for safely executing network and local data operations,
/// handling errors, and checking network connectivity.
abstract class BaseRepository {
  /// Constructs a `BaseRepository` with the given `_networkInfo`.
  BaseRepository(this._networkInfo);

  /// The network information provider, used to check for internet connectivity.
  final NetworkInfo _networkInfo;

  /// Getter for the network information provider.
  NetworkInfo get networkInfo => _networkInfo;

  /// A future that resolves to `true` if the device is connected to the internet, and `false` otherwise.
  Future<bool> get isConnected => networkInfo.isConnected;

  /// Wraps a network operation with error handling and a connectivity check.
  ///
  /// - `operation`: The network operation to execute, which returns a `Future<T>`.
  ///
  /// Returns a `Future<Either<Failure, T>>`, where `Right<T>` contains the successful result
  /// and `Left<Failure>` contains a `ServerFailure` if an error occurs or there is no internet connection.
  Future<Either<Failure, T>> safeNetworkCall<T>(
    Future<T> Function() operation,
  ) async {
    try {
      if (await isConnected) {
        final result = await operation();
        return Right(result);
      } else {
        return const Left(ServerFailure(message: 'No internet connection'));
      }
    } catch (e) {
      return Left(ServerFailure(message: extractErrorMessage(e)));
    }
  }

  /// Wraps a local cache operation with error handling.
  ///
  /// - `operation`: The local operation to execute, which returns a `Future<T>`.
  ///
  /// Returns a `Future<Either<Failure, T>>`, where `Right<T>` contains the successful result
  /// and `Left<Failure>` contains a `CacheFailure` if an error occurs.
  Future<Either<Failure, T>> safeLocalCall<T>(
    Future<T> Function() operation,
  ) async {
    try {
      final result = await operation();
      return Right(result);
    } catch (e) {
      return Left(CacheFailure(message: extractErrorMessage(e)));
    }
  }

  /// Wraps any operation with error handling, assuming it could fail like a server call.
  ///
  /// - `operation`: The operation to execute, which returns a `Future<T>`.
  ///
  /// Returns a `Future<Either<Failure, T>>`, where `Right<T>` contains the successful result
  /// and `Left<Failure>` contains a `ServerFailure` if an error occurs.
  Future<Either<Failure, T>> safeCall<T>(Future<T> Function() operation) async {
    try {
      final result = await operation();
      return Right(result);
    } catch (e) {
      return Left(ServerFailure(message: extractErrorMessage(e)));
    }
  }
}
