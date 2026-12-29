import 'package:hive_flutter/hive_flutter.dart';
import '../../../core/errors/app_exception.dart';

abstract class ViewedPhotosDataSource {
  Future<void> recordView(String photoId);
  int get count;
}

class HiveViewedPhotosDataSource implements ViewedPhotosDataSource {
  const HiveViewedPhotosDataSource({required Box<bool> box}) : _box = box;

  final Box<bool> _box;

  @override
  Future<void> recordView(String photoId) async {
    try {
      if (!_box.containsKey(photoId)) {
        await _box.put(photoId, true);
      }
    } catch (e) {
      throw CacheException(message: 'Failed to record view: $e');
    }
  }

  @override
  int get count => _box.length;
}
