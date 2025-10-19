import 'package:sona_mobile/core/error/exceptions.dart';

/// A generic class for API responses.
class ApiResponse<T> {
  /// The data returned by the API.
  final T? data;
  /// A message associated with the response.
  final String? message;
  /// The status code of the response.
  final int? statusCode;
  /// Whether the request was successful.
  final bool success;
  /// The timestamp of the response.
  final DateTime timestamp;

  /// Creates a new [ApiResponse].
  ApiResponse({
    this.data,
    this.message,
    this.statusCode,
    required this.success,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Whether the request was successful.
  bool get isSuccess => success;

  /// Whether the response has data.
  bool get hasData => data != null;

  /// Returns the data or throws a [ServerException] if the data is null.
  T get dataOrThrow {
    if (data == null) {
      throw ServerException(message: message ?? 'No data available');
    }
    return data!;
  }

  /// Maps the data of the response to a new type.
  ApiResponse<R> map<R>(R Function(T) transform) {
    return ApiResponse<R>(
      data: data != null ? transform(data as T) : null,
      message: message,
      statusCode: statusCode,
      success: success,
      timestamp: timestamp,
    );
  }

  /// Creates a copy of this [ApiResponse] with the given fields replaced.
  ApiResponse<T> copyWith({
    T? data,
    String? message,
    int? statusCode,
    bool? success,
    DateTime? timestamp,
  }) {
    return ApiResponse<T>(
      data: data ?? this.data,
      message: message ?? this.message,
      statusCode: statusCode ?? this.statusCode,
      success: success ?? this.success,
      timestamp: timestamp ?? this.timestamp,
    );
  }

  /// Converts this [ApiResponse] to a map.
  Map<String, dynamic> toMap() {
    return {
      'data': data,
      'message': message,
      'statusCode': statusCode,
      'success': success,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  /// Creates a new [ApiResponse] from a map.
  factory ApiResponse.fromMap(
      Map<String, dynamic> map,
      T Function(dynamic)? fromJson,
      ) {
    return ApiResponse<T>(
      data: fromJson != null && map['data'] != null ? fromJson(map['data']) : map['data'] as T?,
      message: map['message'] as String?,
      statusCode: map['statusCode'] as int?,
      success: map['success'] == null
          ? false
          : map['success'] is bool
              ? map['success'] as bool
              : (map['success'].toString().toLowerCase() == 'true'),
    );
  }

  /// Creates a new successful [ApiResponse].
  factory ApiResponse.success(T data, {String? message, int? statusCode}) {
    return ApiResponse<T>(
      data: data,
      message: message,
      statusCode: statusCode,
      success: true,
    );
  }

  /// Creates a new error [ApiResponse].
  factory ApiResponse.error(String message, {int? statusCode}) {
    return ApiResponse<T>(
      data: null,
      message: message,
      statusCode: statusCode,
      success: false,
    );
  }

  /// Creates a new empty [ApiResponse].
  factory ApiResponse.empty({String? message}) {
    return ApiResponse<T>(
      data: null,
      message: message,
      statusCode: null,
      success: true,
    );
  }

  @override
  String toString() {
    return 'ApiResponse{data: $data, message: $message, statusCode: $statusCode, success: $success, timestamp: $timestamp}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ApiResponse<T> &&
        other.data == data &&
        other.message == message &&
        other.statusCode == statusCode &&
        other.success == success;
  }

  @override
  int get hashCode {
    return Object.hash(data, message, statusCode, success);
  }
}