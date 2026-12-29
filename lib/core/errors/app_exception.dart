sealed class AppException implements Exception {
  const AppException({required this.message, this.statusCode});

  final String message;
  final int? statusCode;

  /// A short, human-readable description safe to show directly to users —
  /// distinct from [message], which may hold a raw/technical string forwarded
  /// from Dio or the API response.
  String get userMessage => message;

  @override
  String toString() => message;
}

final class NetworkException extends AppException {
  const NetworkException({required super.message}) : super(statusCode: null);

  @override
  String get userMessage =>
      "You're offline. Check your connection and try again.";
}

final class ApiException extends AppException {
  const ApiException({required super.message, required int statusCode})
      : super(statusCode: statusCode);

  @override
  String get userMessage => switch (statusCode) {
        404 => 'This could not be found.',
        401 || 403 => "You're not authorized to do that.",
        429 => 'Too many requests. Please wait a moment and try again.',
        _ => 'Something went wrong with that request. Please try again.',
      };
}

final class ServerException extends AppException {
  const ServerException({super.message = 'An unexpected server error occurred.'})
      : super(statusCode: null);

  @override
  String get userMessage =>
      "Unsplash's servers are having issues right now. Please try again shortly.";
}

final class CacheException extends AppException {
  const CacheException({super.message = 'Cache read/write failed.'})
      : super(statusCode: null);

  @override
  String get userMessage => "We couldn't load your saved data.";
}

final class TimeoutException extends AppException {
  const TimeoutException({super.message = 'The request timed out.'})
      : super(statusCode: null);

  @override
  String get userMessage =>
      'That took too long. Check your connection and try again.';
}

final class PermissionException extends AppException {
  const PermissionException({super.message = 'Permission denied.'})
      : super(statusCode: null);

  @override
  String get userMessage =>
      'Prism needs access to your photo library to save downloads. '
      'Enable it in Settings.';
}

final class UnknownException extends AppException {
  const UnknownException({super.message = 'An unknown error occurred.'})
      : super(statusCode: null);

  @override
  String get userMessage => 'Something unexpected happened. Please try again.';
}
