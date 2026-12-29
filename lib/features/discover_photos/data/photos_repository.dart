import '../../../core/constants/api_constants.dart';
import '../../photo_details/data/photo_detail_model.dart';
import 'photo_model.dart';
import 'photos_datasource.dart';

class PhotosRepository {
  const PhotosRepository({required PhotosDataSource dataSource})
      : _dataSource = dataSource;

  final PhotosDataSource _dataSource;

  Future<List<PhotoModel>> getPhotos({
    int page = ApiConstants.defaultPage,
    int perPage = ApiConstants.defaultPerPage,
  }) {
    return _dataSource.getPhotos(page: page, perPage: perPage);
  }

  Future<List<PhotoModel>> searchPhotos({
    required String query,
    int page = ApiConstants.defaultPage,
    int perPage = ApiConstants.defaultPerPage,
  }) {
    return _dataSource.searchPhotos(query: query, page: page, perPage: perPage);
  }

  Future<PhotoDetailModel> getPhoto(String id) {
    return _dataSource.getPhoto(id);
  }
}
