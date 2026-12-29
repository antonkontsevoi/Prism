import 'dart:async';

import 'package:hive_flutter/hive_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/cache/cache_constants.dart';
import '../../../core/cache/favorites_cache_manager.dart';
import '../../photo_details/data/photo_detail_model.dart';
import '../data/favorites_datasource.dart';
import '../data/favorites_repository.dart';

part 'favorites_notifier.g.dart';

// ─── Box ─────────────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Future<Box<String>> favoritesBox(Ref ref) async {
  final box = await Hive.openBox<String>(CacheConstants.favoritesBoxName);
  ref.onDispose(box.close);
  return box;
}

// ─── DataSource ───────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Future<FavoritesDataSource> favoritesDataSource(Ref ref) async {
  final box = await ref.watch(favoritesBoxProvider.future);
  return HiveFavoritesDataSource(box: box);
}

// ─── Repository ───────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Future<FavoritesRepository> favoritesRepository(Ref ref) async {
  final dataSource = await ref.watch(favoritesDataSourceProvider.future);
  return FavoritesRepository(dataSource: dataSource);
}

// ─── Notifier ─────────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
class FavoritesNotifier extends _$FavoritesNotifier {
  late FavoritesRepository _repo;

  @override
  Future<List<PhotoDetailModel>> build() async {
    _repo = await ref.watch(favoritesRepositoryProvider.future);
    return _repo.getFavorites();
  }

  Future<void> addFavorite(PhotoDetailModel photo) async {
    await _repo.addFavorite(photo);
    final current = state.value ?? [];
    if (!current.any((p) => p.id == photo.id)) {
      state = AsyncData([photo, ...current]);
    }
    // Best-effort pin: guarantees the thumbnail survives offline even if
    // the shared browsing cache later evicts it. A failed download (e.g.
    // favoriting while briefly offline) shouldn't block the favorite itself.
    unawaited(_pinThumbnail(photo.urls.small));
  }

  Future<void> _pinThumbnail(String url) async {
    try {
      await FavoritesCacheManager.instance.downloadFile(url);
    } catch (_) {}
  }

  Future<void> removeFavorite(String photoId) async {
    final matches = (state.value ?? []).where((p) => p.id == photoId);
    final urlToEvict = matches.isEmpty ? null : matches.first.urls.small;

    await _repo.removeFavorite(photoId);
    state = AsyncData(
      (state.value ?? []).where((p) => p.id != photoId).toList(),
    );

    if (urlToEvict != null) {
      unawaited(
        FavoritesCacheManager.instance
            .removeFile(urlToEvict)
            .catchError((_) {}),
      );
    }
  }

  Future<void> toggleFavorite(PhotoDetailModel photo) async {
    if (_repo.isFavorited(photo.id)) {
      await removeFavorite(photo.id);
    } else {
      await addFavorite(photo);
    }
  }
}

// ─── Derived IDs ──────────────────────────────────────────────────────────────

@Riverpod(keepAlive: true)
Set<String> favoritedIds(Ref ref) {
  return ref.watch(favoritesProvider).maybeWhen(
        data: (list) => list.map((p) => p.id).toSet(),
        orElse: () => const {},
      );
}
