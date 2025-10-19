import 'package:sona_mobile/core/api/api_response.dart';
import 'package:sona_mobile/core/api/base_api_client.dart';
import 'package:sona_mobile/core/error/exceptions.dart';

/// This file defines the `BaseDataSource` class, an abstract class that serves as a foundational component for data sources that interact with a remote API.
/// It encapsulates common data fetching and error handling logic, leveraging a `BaseApiClient` for making HTTP requests.
/// This class is designed to be extended by specific data source implementations that require API communication.
///
/// An abstract class that provides a base for data sources that fetch data from a remote API.
/// It handles the common logic for making API requests and processing their responses,
/// including error handling and data parsing.
abstract class BaseDataSource {
  /// Constructs a `BaseDataSource` with the given `apiClient`.
  BaseDataSource(this.apiClient);

  /// The API client used to make HTTP requests.
  final BaseApiClient apiClient;

  /// A generic method to perform an API request and handle its response.
  /// It takes a function `apiCall` that returns a `Future<ApiResponse<T>>`.
  /// It handles exceptions and unsuccessful responses by throwing a `ServerException`.
  ///
  /// - `apiCall`: A function that initiates the API request.
  /// - `customErrorMessage`: An optional custom error message to use in case of failure.
  ///
  /// Returns the data from the response if the request is successful.
  Future<T> _request<T>(
    Future<ApiResponse<T>> Function() apiCall, {
    String? customErrorMessage,
  }) async {
    try {
      final response = await apiCall();
      if (!response.isSuccess) {
        throw ServerException(
          message: customErrorMessage ?? response.message ?? 'Request failed',
        );
      }
      return response.dataOrThrow;
    } catch (e) {
      // If it's already a ServerException, rethrow it
      if (e is ServerException) {
        rethrow;
      }
      // Otherwise, wrap it in a ServerException
      throw ServerException(message: customErrorMessage ?? e.toString());
    }
  }

  /// Performs a GET request to the specified `path`.
  ///
  /// - `path`: The URL path for the request.
  /// - `queryParameters`: Optional query parameters for the request.
  /// - `fromJson`: An optional function to parse the JSON response into an object of type `T`.
  ///
  /// Returns the data from the response.
  Future<T> getData<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) {
    return _request(
      () => apiClient.getData<T>(
        path,
        queryParameters: queryParameters,
        fromJson: fromJson,
      ),
    );
  }

  /// Performs a POST request to the specified `path`.
  ///
  /// - `path`: The URL path for the request.
  /// - `data`: The body of the request.
  /// - `queryParameters`: Optional query parameters for the request.
  /// - `fromJson`: An optional function to parse the JSON response into an object of type `T`.
  /// - `maxRetries`: The maximum number of retries for the request.
  ///
  /// Returns the data from the response.
  Future<T> postData<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
    int maxRetries = 3,
  }) {
    return _request(
      () => apiClient.postData<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        fromJson: fromJson,
        maxRetries: maxRetries,
      ),
    );
  }

  /// Performs a PATCH request to the specified `path`.
  ///
  /// - `path`: The URL path for the request.
  /// - `data`: The body of the request.
  /// - `queryParameters`: Optional query parameters for the request.
  /// - `fromJson`: An optional function to parse the JSON response into an object of type `T`.
  /// - `maxRetries`: The maximum number of retries for the request.
  ///
  /// Returns the data from the response.
  Future<T> patchData<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
    int maxRetries = 3,
  }) {
    return _request(
      () => apiClient.patchData<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        fromJson: fromJson,
        maxRetries: maxRetries,
      ),
    );
  }

  /// Performs a PUT request to the specified `path`.
  ///
  /// - `path`: The URL path for the request.
  /// - `data`: The body of the request.
  /// - `queryParameters`: Optional query parameters for the request.
  /// - `fromJson`: An optional function to parse the JSON response into an object of type `T`.
  ///
  /// Returns the data from the response.
  Future<T> putData<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) {
    return _request(
      () => apiClient.putData<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        fromJson: fromJson,
      ),
    );
  }

  /// Performs a DELETE request to the specified `path`.
  ///
  /// - `path`: The URL path for the request.
  /// - `queryParameters`: Optional query parameters for the request.
  /// - `fromJson`: An optional function to parse the JSON response into an object of type `T`.
  ///
  /// Returns the data from the response.
  Future<T> deleteData<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    T Function(dynamic)? fromJson,
  }) {
    return _request(
      () => apiClient.deleteData<T>(
        path,
        queryParameters: queryParameters,
        fromJson: fromJson,
      ),
    );
  }
}
