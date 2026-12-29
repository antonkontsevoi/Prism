import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'dio_client.dart';

part 'dio_provider.g.dart';

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  return DioClient.create();
}

// Plain client with no baseUrl/auth headers — for fetching image assets
// directly from Unsplash's CDN, as opposed to the api.unsplash.com API.
@Riverpod(keepAlive: true)
Dio assetDio(Ref ref) {
  return Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
}
