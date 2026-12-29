import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/cache/cache_constants.dart';
import '../data/viewed_photos_datasource.dart';
import '../data/viewed_photos_repository.dart';

part 'viewed_photos_notifier.g.dart';

@Riverpod(keepAlive: true)
Future<Box<bool>> viewedPhotosBox(Ref ref) async {
  final box = await Hive.openBox<bool>(CacheConstants.viewedPhotosBoxName);
  ref.onDispose(box.close);
  return box;
}

@Riverpod(keepAlive: true)
Future<ViewedPhotosDataSource> viewedPhotosDataSource(Ref ref) async {
  final box = await ref.watch(viewedPhotosBoxProvider.future);
  return HiveViewedPhotosDataSource(box: box);
}

@Riverpod(keepAlive: true)
Future<ViewedPhotosRepository> viewedPhotosRepository(Ref ref) async {
  final dataSource = await ref.watch(viewedPhotosDataSourceProvider.future);
  return ViewedPhotosRepository(dataSource: dataSource);
}

@Riverpod(keepAlive: true)
class ViewedPhotosNotifier extends _$ViewedPhotosNotifier {
  ViewedPhotosRepository? _repo;

  @override
  Future<int> build() async {
    _repo = await ref.watch(viewedPhotosRepositoryProvider.future);
    return _repo!.count;
  }

  Future<void> recordView(String photoId) async {
    if (_repo == null) await future;
    await _repo!.recordView(photoId);
    state = AsyncData(_repo!.count);
  }
}
