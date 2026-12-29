import 'package:dio/dio.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/errors/error_mapper.dart';
import '../../photo_details/data/photo_detail_model.dart';
import 'photo_model.dart';

abstract class PhotosDataSource {
  Future<List<PhotoModel>> getPhotos({
    required int page,
    required int perPage,
  });

  Future<List<PhotoModel>> searchPhotos({
    required String query,
    required int page,
    required int perPage,
  });

  Future<PhotoDetailModel> getPhoto(String id);
}

class PhotosDataSourceImpl implements PhotosDataSource {
  const PhotosDataSourceImpl({required Dio dio}) : _dio = dio;

  final Dio _dio;

  @override
  Future<List<PhotoModel>> getPhotos({
    required int page,
    required int perPage,
  }) async {
    return _fetchList(
      '/photos',
      queryParameters: {'page': page, 'per_page': perPage},
    );
  }

  @override
  Future<List<PhotoModel>> searchPhotos({
    required String query,
    required int page,
    required int perPage,
  }) {
    return _fetchSearchEnvelope(
      '/search/photos',
      queryParameters: {'query': query, 'page': page, 'per_page': perPage},
    );
  }

  Future<List<PhotoModel>> _fetchList(
    String path, {
    required Map<String, dynamic> queryParameters,
  }) async {
    try {
      final response = await _dio.get<List<dynamic>>(
        path,
        queryParameters: queryParameters,
      );

      final data = response.data;
      if (data == null) {
        throw const ServerException(message: 'Empty response body.');
      }

      return data
          .cast<Map<String, dynamic>>()
          .map(PhotoModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    } on AppException {
      rethrow;
    } catch (e) {
      throw ErrorMapper.fromObject(e);
    }
  }

  @override
  Future<PhotoDetailModel> getPhoto(String id) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>('/photos/$id');
      final data = response.data;
      if (data == null) {
        throw const ServerException(message: 'Empty response body.');
      }
      return PhotoDetailModel.fromJson(data);
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    } on AppException {
      rethrow;
    } catch (e) {
      throw ErrorMapper.fromObject(e);
    }
  }

  Future<List<PhotoModel>> _fetchSearchEnvelope(
    String path, {
    required Map<String, dynamic> queryParameters,
  }) async {
    try {
      final response = await _dio.get<Map<String, dynamic>>(
        path,
        queryParameters: queryParameters,
      );

      final data = response.data;
      if (data == null) {
        throw const ServerException(message: 'Empty response body.');
      }

      final results = data['results'] as List<dynamic>?;
      if (results == null) {
        throw const ServerException(message: 'Missing results field.');
      }

      return results
          .cast<Map<String, dynamic>>()
          .map(PhotoModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw ErrorMapper.fromDioException(e);
    } on AppException {
      rethrow;
    } catch (e) {
      throw ErrorMapper.fromObject(e);
    }
  }
}
