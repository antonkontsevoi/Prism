import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/api_constants.dart';

class DioClient {
  DioClient._();

  static Dio create() {
    final dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        headers: {
          'Authorization': 'Client-ID ${ApiConstants.accessKey}',
          'Accept-Version': ApiConstants.acceptVersion,
          'Content-Type': 'application/json',
        },
      ),
    );

    // Logging only in debug/profile builds — stripped from release.
    assert(() {
      dio.interceptors.add(
        LogInterceptor(
          requestBody: false,
          responseBody: true,
          logPrint: (obj) => debugPrint(obj.toString()),
        ),
      );
      return true;
    }());

    return dio;
  }
}
