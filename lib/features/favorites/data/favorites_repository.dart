import '../../photo_details/data/photo_detail_model.dart';
import 'favorites_datasource.dart';

class FavoritesRepository {
  const FavoritesRepository({required FavoritesDataSource dataSource})
      : _dataSource = dataSource;

  final FavoritesDataSource _dataSource;

  Future<List<PhotoDetailModel>> getFavorites() => _dataSource.getFavorites();

  Future<void> addFavorite(PhotoDetailModel photo) =>
      _dataSource.addFavorite(photo);

  Future<void> removeFavorite(String photoId) =>
      _dataSource.removeFavorite(photoId);

  bool isFavorited(String photoId) => _dataSource.isFavorited(photoId);

  PhotoDetailModel? getFavorite(String photoId) =>
      _dataSource.getFavorite(photoId);
}
