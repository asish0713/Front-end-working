import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sona_mobile/core/config/flavor_config.dart';
import 'package:sona_mobile/core/constants/api_keys.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';
import 'package:sona_mobile/core/di/base_injection.dart';
import 'package:sona_mobile/core/local_storage/auth_local_storage.dart';
import 'package:sona_mobile/core/usecase/usecase.dart';
import 'package:sona_mobile/features/auth/domain/services/auth_event_bus.dart';
import 'package:sona_mobile/features/auth/domain/usecases/refresh_token_usecase.dart';
import 'package:sona_mobile/features/auth/presentation/bloc/auth/auth_bloc.dart';

/// An enhanced Dio client that handles authentication and token refreshing.
class EnhancedDioClient {
  /// Creates a new [EnhancedDioClient].
  EnhancedDioClient({bool enableLogging = true})
    : _dio = Dio(
        BaseOptions(
          baseUrl: FlavorConfig.instance.apiBaseUrl,
          connectTimeout: Endpoints.connectionTimeout,
          receiveTimeout: Endpoints.receiveTimeout,
          headers: {'Content-Type': Endpoints.contentType},
        ),
      )
  {
    if (enableLogging) {
      _dio.interceptors.add(
        LogInterceptor(
          request: true,
          responseBody: true,
          requestBody: true,
          requestHeader: true,
        ),
      );
    }
    _dio.interceptors.add(_createInterceptor());
  }
  final Dio _dio;
  final CancelToken _cancelToken = CancelToken();

  /// The underlying [Dio] instance.
  Dio get dio => _dio;

  /// Creates a [QueuedInterceptorsWrapper] that handles authentication and token refreshing.
  QueuedInterceptorsWrapper _createInterceptor() {
    return QueuedInterceptorsWrapper(
      onRequest: (options, handler) async {
        final token = await BaseInjection.get<AuthLocalStorage>()
            .getAccessToken();
        if (token != null) {
          options.headers['Authorization'] = 'Bearer $token';
        }
        return handler.next(options);
      },
      onError: (err, handler) async {
        final statusCode = err.response?.statusCode;
        final errorCode = err.response?.data['error'];

        if (statusCode == 404 && errorCode == ApiKeys.userNotFound) {
          // If user not found, logout directly
          BaseInjection.get<AuthEventBus>().add(AuthLogoutRequested());
          return handler.next(err);
        }

        // If 401 error due to invalid access token, try to refresh token
        if (statusCode == 401 &&
            (errorCode == ApiKeys.invalidAccessToken ||
                errorCode == ApiKeys.unauthorized)) {
          try {
            print('Attempting to refresh token...');

            // Call refresh token use case
            final refreshTokenUseCase =
                BaseInjection.get<RefreshTokenUseCase>();
            final result = await refreshTokenUseCase(NoParams());
            if (result.isLeft()) {
              print('Failed to refresh token');
              // Logout if refresh fails
              BaseInjection.get<AuthEventBus>().add(AuthLogoutRequested());
              return handler.next(err);
            } else {
              print('Token refreshed successfully');
              final newToken = result.getOrElse(() => throw Exception());
              // Update token to header
              err.requestOptions.headers['Authorization'] =
                  'Bearer ${newToken.accessToken}';
            }

            // Retry request
            final clonedResponse = await _dio.request(
              err.requestOptions.path,
              options: Options(
                method: err.requestOptions.method,
                headers: err.requestOptions.headers,
              ),
              data: err.requestOptions.data,
              queryParameters: err.requestOptions.queryParameters,
            );

            return handler.resolve(clonedResponse);
          } catch (e) {
            // Logout on any error during refresh
            BaseInjection.get<AuthEventBus>().add(AuthLogoutRequested());
            return handler.next(err);
          }
        }
        return handler.next(err);
      },
    );
  }

  Future<dynamic> _request(Future<Response<dynamic>> Function() action) async {
    try {
      final response = await action();
      return response.data;
    } catch (e, s) {
      debugPrint('Dio error: $e\n$s');
      rethrow;
    }
  }

  /// Makes a GET request to the given [path].
  Future<dynamic> get(
    String path,
    {
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onReceiveProgress,
  }
  ) => _request(
    () => _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
      cancelToken: _cancelToken,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Makes a POST request to the given [path].
  Future<dynamic> post(
    String path,
    {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }
  ) => _request(
    () => _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: _cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Makes a PUT request to the given [path].
  Future<dynamic> put(
    String path,
    {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }
  ) => _request(
    () => _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: _cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Makes a DELETE request to the given [path].
  Future<dynamic> delete(
    String path,
    {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }
  ) => _request(
    () => _dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: _cancelToken,
    ),
  );

  /// Makes a PATCH request to the given [path].
  Future<dynamic> patch(
    String path,
    {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }
  ) => _request(
    () => _dio.patch(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
      cancelToken: _cancelToken,
      onSendProgress: onSendProgress,
      onReceiveProgress: onReceiveProgress,
    ),
  );

  /// Downloads a file from the given [url] to the given [savePath].
  Future<void> download(
    String url,
    String savePath,
    {
    Map<String, dynamic>? queryParameters,
    Options? options,
    ProgressCallback? onReceiveProgress,
  }
  ) async {
    await _request(
      () => _dio.download(
        url,
        savePath,
        queryParameters: queryParameters,
        options: options,
        cancelToken: _cancelToken,
        onReceiveProgress: onReceiveProgress,
      ),
    );
  }

  // ==== Helpers ====
  /// Adds an interceptor to the Dio instance.
  void addInterceptor(Interceptor interceptor) =>
      _dio.interceptors.add(interceptor);

  /// Removes an interceptor from the Dio instance.
  void removeInterceptor(Interceptor interceptor) =>
      _dio.interceptors.remove(interceptor);

  /// Clears all interceptors from the Dio instance.
  void clearInterceptors() => _dio.interceptors.clear();

  /// Sets the authentication token.
  void setAuthToken(String token) =>
      _dio.options.headers['Authorization'] = 'Bearer $token';

  /// Removes the authentication token.
  void removeAuthToken() => _dio.options.headers.remove('Authorization');

  /// Sets a header.
  void setHeader(String key, String value) => _dio.options.headers[key] = value;

  /// Removes a header.
  void removeHeader(String key) => _dio.options.headers.remove(key);

  /// The headers of the Dio instance.
  Map<String, dynamic> get headers => Map.from(_dio.options.headers);

  /// Sets the timeout.
  void setTimeout(Duration timeout) {
    _dio.options.connectTimeout = timeout;
    _dio.options.receiveTimeout = timeout;
  }

  /// The timeout of the Dio instance.
  Duration get timeout =>
      _dio.options.connectTimeout ?? const Duration(seconds: 30);

  /// Cancels all requests.
  void cancelAllRequests([String? reason]) {
    _cancelToken.cancel(reason);
  }
}