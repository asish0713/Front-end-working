import 'package:dio/dio.dart';
import 'package:sona_mobile/core/api/api_response.dart';
import 'package:sona_mobile/core/api/enhanced_dio_client.dart';
import 'package:sona_mobile/core/error/exceptions.dart';

/// A base API client that uses an [EnhancedDioClient] to make requests.
class BaseApiClient extends EnhancedDioClient {
  /// Creates a new [BaseApiClient].
  BaseApiClient() : super();

  /// Makes a GET request to the given [path].
  Future<ApiResponse<T>> getData<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) {
    return _request<T>(
      () => get(path, queryParameters: queryParameters),
      fromJson: fromJson,
    );
  }

  /// Makes a POST request to the given [path].
  Future<ApiResponse<T>> postData<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
    int maxRetries = 3,
  }) {
    return _request<T>(
      () => post(path, data: data, queryParameters: queryParameters),
      fromJson: fromJson,
      maxRetries: maxRetries,
    );
  }

  /// Makes a PATCH request to the given [path].
   Future<ApiResponse<T>> patchData<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
    int maxRetries = 3,
  }) {
    return _request<T>(
      () => patch(path, data: data, queryParameters: queryParameters),
      fromJson: fromJson,
      maxRetries: maxRetries,
    );
  }

  /// Makes a PUT request to the given [path].
  Future<ApiResponse<T>> putData<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) {
    return _request<T>(
      () => put(path, data: data, queryParameters: queryParameters),
      fromJson: fromJson,
    );
  }

  /// Makes a DELETE request to the given [path].
  Future<ApiResponse<T>> deleteData<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) {
    return _request<T>(
      () => delete(path, queryParameters: queryParameters),
      fromJson: fromJson,
    );
  }

  /// Generic request wrapper with optional retry
  Future<ApiResponse<T>> _request<T>(
    Future<dynamic> Function() request, {
    T Function(dynamic)? fromJson,
    int maxRetries = 1,
  }) async {
    int attempts = 0;
    while (attempts < maxRetries) {
      try {
        final data = await request();
        final processedData = fromJson != null ? fromJson(data) : data as T;
        return ApiResponse.success(
          processedData,
          message: 'Success',
          statusCode: 200,
        );
      } catch (e) {
        attempts++;
        if (attempts >= maxRetries) {
          handleApiError(e);
          rethrow;
        }
        await Future.delayed(Duration(seconds: attempts));
      }
    }
    // Should never reach here
    return ApiResponse.error('Unexpected error');
  }

  /// Handle common API errors
  void handleApiError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          throw ServerException(message: 'Request timeout');
        case DioExceptionType.badResponse:
          final statusCode = error.response?.statusCode;
          final message =
              error.response?.data?['message']?.toString() ??
              error.response?.data?['error']?.toString() ??
              'Server error';
          throw ServerException(message: 'HTTP $statusCode: $message');
        case DioExceptionType.cancel:
          throw ServerException(message: 'Request cancelled');
        case DioExceptionType.connectionError:
          throw ServerException(message: 'No internet connection');
        default:
          throw ServerException(message: 'Network error');
      }
    } else {
      throw ServerException(message: error.toString());
    }
  }
}