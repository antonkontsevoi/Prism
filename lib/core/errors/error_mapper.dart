import 'package:dio/dio.dart';
import 'app_exception.dart';

class ErrorMapper {
  ErrorMapper._();

  static AppException fromDioException(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutException();

      case DioExceptionType.connectionError:
        return NetworkException(
          message: e.message ?? 'No internet connection.',
        );

      case DioExceptionType.badResponse:
        final statusCode = e.response?.statusCode ?? 0;
        final serverMessage = _extractServerMessage(e.response?.data);
        if (statusCode >= 500) {
          return ServerException(
            message: serverMessage ?? 'Server error ($statusCode).',
          );
        }
        return ApiException(
          message: serverMessage ?? 'API error ($statusCode).',
          statusCode: statusCode,
        );

      case DioExceptionType.cancel:
        return const UnknownException(message: 'Request was cancelled.');

      case DioExceptionType.badCertificate:
        return const NetworkException(message: 'SSL certificate error.');

      case DioExceptionType.unknown:
        return UnknownException(message: e.message ?? 'Unknown error.');
    }
  }

  static AppException fromObject(Object e) {
    if (e is DioException) return fromDioException(e);
    if (e is AppException) return e;
    return UnknownException(message: e.toString());
  }

  // Unsplash error format: {"errors": ["..."]}
  static String? _extractServerMessage(dynamic body) {
    if (body is Map<String, dynamic>) {
      final errors = body['errors'];
      if (errors is List && errors.isNotEmpty) {
        return errors.first.toString();
      }
      final message = body['message'];
      if (message is String) return message;
    }
    return null;
  }
}
