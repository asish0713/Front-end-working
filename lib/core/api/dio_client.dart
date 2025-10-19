import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sona_mobile/core/config/flavor_config.dart';
import 'package:sona_mobile/core/constants/endpoints.dart';

/// A Dio client that can be used to make HTTP requests.
class DioClient {
  late final Dio _dio;

  /// Creates a new [DioClient].
  DioClient() {
    _dio = Dio();

    _dio
      ..options.baseUrl = FlavorConfig.instance.apiBaseUrl
      ..options.connectTimeout = Endpoints.connectionTimeout
      ..options.receiveTimeout = Endpoints.receiveTimeout
      ..options.headers = {'Content-Type': Endpoints.contentType}
      ..interceptors.add(LogInterceptor(
        request: true,
        responseBody: true,
        requestBody: true,
        requestHeader: true,
      ))
      ..interceptors.add(_createInterceptor());
  }

  QueuedInterceptorsWrapper _createInterceptor() {
    return QueuedInterceptorsWrapper(
      onRequest: (options, handler) async {
        return handler.next(options);
      },
      onError: (err, handler) async {
        return handler.next(err);
      },
    );
  }

  /// Makes a GET request to the given [path].
  Future<dynamic> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response<dynamic> response = await _dio.get(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data;
    } catch (e) {
      debugPrint(e.toString());
      rethrow;
    }
  }

  /// Makes a POST request to the given [path].
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
    ProgressCallback? onSendProgress,
    ProgressCallback? onReceiveProgress,
  }) async {
    try {
      final Response<dynamic> response = await _dio.post(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
        onSendProgress: onSendProgress,
        onReceiveProgress: onReceiveProgress,
      );
      return response.data;
    } catch (e) {
      debugPrint(e.toString());
      rethrow;
    }
  }
}