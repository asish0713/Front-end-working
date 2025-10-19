import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

/// Abstract class for checking network connectivity.
/// Provides a contract for checking if the device is connected to the internet.
abstract class NetworkInfo {
  /// Returns true if the device has internet access.
  Future<bool> get isConnected;
}

/// Implementation of [NetworkInfo] using [InternetConnection].
class NetworkInfoImpl implements NetworkInfo {
  /// Creates an instance with the provided [InternetConnection].
  NetworkInfoImpl(this.connectionChecker);

  /// The internet connection checker instance.
  final InternetConnection connectionChecker;

  /// Checks if the device has internet access.
  @override
  Future<bool> get isConnected => connectionChecker.hasInternetAccess;
}
