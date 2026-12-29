import 'dart:typed_data';

import 'package:dio/dio.dart';

import '../../../core/errors/app_exception.dart';
import '../../../core/errors/error_mapper.dart';

abstract class DownloadDataSource {
  Future<Uint8List> downloadBytes(String url);

  /// Pings Unsplash's `download_location` endpoint, as required by the API
  /// guidelines whenever a photo download is triggered.
  Future<void> registerDownload(String downloadLocationUrl);
}

class DownloadDataSourceImpl implements DownloadDataSource {
  const DownloadDataSourceImpl({required Dio assetDio, required Dio apiDio})
      : _assetDio = assetDio,
        _apiDio = apiDio;

  final Dio _assetDio;
  final Dio _apiDio;

  @override
  Future<Uint8List> downloadBytes(String url) async {
    try {
      final response = await _assetDio.get<List<int>>(
        url,
        options: Options(responseType: ResponseType.bytes),
      );
      final data = response.data;
      if (data == null) {
        throw const UnknownException(message: 'Empty download response.');
      }
      return Uint8List.fromList(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }

  @override
  Future<void> registerDownload(String downloadLocationUrl) async {
    try {
      await _apiDio.get<void>(downloadLocationUrl);
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    }
  }
}
