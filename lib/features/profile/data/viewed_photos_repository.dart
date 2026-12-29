import 'viewed_photos_datasource.dart';

class ViewedPhotosRepository {
  const ViewedPhotosRepository({required ViewedPhotosDataSource dataSource})
      : _dataSource = dataSource;

  final ViewedPhotosDataSource _dataSource;

  Future<void> recordView(String photoId) => _dataSource.recordView(photoId);

  int get count => _dataSource.count;
}
