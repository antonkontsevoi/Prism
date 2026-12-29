import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/errors/app_exception.dart';
import '../../photo_details/data/photo_detail_model.dart';

abstract class FavoritesDataSource {
  Future<List<PhotoDetailModel>> getFavorites();
  Future<void> addFavorite(PhotoDetailModel photo);
  Future<void> removeFavorite(String photoId);

  /// Synchronous — Hive keeps all keys in memory (O(1) lookup, no disk I/O).
  bool isFavorited(String photoId);

  /// Synchronous read of a single cached favorite, or `null` if not favorited.
  PhotoDetailModel? getFavorite(String photoId);
}

class HiveFavoritesDataSource implements FavoritesDataSource {
  const HiveFavoritesDataSource({required Box<String> box}) : _box = box;

  final Box<String> _box;

  @override
  Future<List<PhotoDetailModel>> getFavorites() async {
    try {
      return _box.values
          .map((json) => PhotoDetailModel.fromJson(
              jsonDecode(json) as Map<String, dynamic>))
          .toList()
          .reversed
          .toList();
    } catch (e) {
      throw CacheException(message: 'Failed to read favorites: $e');
    }
  }

  @override
  Future<void> addFavorite(PhotoDetailModel photo) async {
    try {
      await _box.put(photo.id, jsonEncode(photo.toJson()));
    } catch (e) {
      throw CacheException(message: 'Failed to save favorite: $e');
    }
  }

  @override
  Future<void> removeFavorite(String photoId) async {
    try {
      await _box.delete(photoId);
    } catch (e) {
      throw CacheException(message: 'Failed to remove favorite: $e');
    }
  }

  @override
  bool isFavorited(String photoId) => _box.containsKey(photoId);

  @override
  PhotoDetailModel? getFavorite(String photoId) {
    final json = _box.get(photoId);
    if (json == null) return null;
    return PhotoDetailModel.fromJson(jsonDecode(json) as Map<String, dynamic>);
  }
}
