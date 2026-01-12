import 'package:dio/dio.dart';

class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => 'ApiException: $message (statusCode: $statusCode)';
}

class ErrorHandler {
  static ApiException handle(Object error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
        case DioExceptionType.sendTimeout:
        case DioExceptionType.receiveTimeout:
          return ApiException('Connection timed out');
        case DioExceptionType.badResponse:
          final res = error.response;
          String msg = 'Request failed';
          if (res?.data is Map<String, dynamic> &&
              res!.data['message'] != null) {
            msg = res.data['message'].toString();
          } else if (res?.statusMessage != null) {
            msg = res!.statusMessage!;
          }
          return ApiException(msg, statusCode: res?.statusCode);
        case DioExceptionType.cancel:
          return ApiException('Request was cancelled');
        case DioExceptionType.badCertificate:
          return ApiException('Bad certificate');
        case DioExceptionType.connectionError:
          return ApiException('Network error');
        case DioExceptionType.unknown:
          return ApiException(error.message ?? 'Network error');
      }
    }

    if (error is ApiException) return error;
    return ApiException(error.toString());
  }
}
