import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../data/photo_detail_model.dart';
import '../../discover_photos/presentation/photos_notifier.dart';
import '../../favorites/presentation/favorites_notifier.dart';

part 'photo_detail_notifier.g.dart';

@riverpod
Future<PhotoDetailModel> photoDetail(Ref ref, String id) async {
  // Favorited photos are served entirely from the local cache — never the
  // network — since we already persisted the full detail when it was
  // favorited (see FavoritesNotifier.addFavorite).
  final favoritesRepo = await ref.watch(favoritesRepositoryProvider.future);
  final cached = favoritesRepo.getFavorite(id);
  if (cached != null) return cached;

  return ref.read(photosRepositoryProvider).getPhoto(id);
}
