import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'cache_constants.dart';

/// Dedicated disk cache for favorited photo thumbnails, kept separate from
/// [PrismCacheManager] so they're never evicted by ordinary browsing —
/// they're pinned/removed explicitly when a photo is favorited/unfavorited.
class FavoritesCacheManager extends CacheManager {
  static const String _cacheKey = 'prismFavoritesCache';

  static final FavoritesCacheManager instance = FavoritesCacheManager._();

  FavoritesCacheManager._()
      : super(
          Config(
            _cacheKey,
            stalePeriod: CacheConstants.favoritesDiskStalePeriod,
            maxNrOfCacheObjects: CacheConstants.favoritesDiskMaxObjects,
          ),
        );
}
