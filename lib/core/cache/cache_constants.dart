abstract final class CacheConstants {
  // --- In-memory image cache (Flutter's PaintingBinding.imageCache) ---
  /// Maximum number of decoded image objects kept in RAM.
  /// 10 photos/page × 10 pages covers typical session depth.
  static const int memoryImageMaxItems = 100;

  /// Maximum decoded image bytes in RAM (50 MB).
  /// Decoded 400px Unsplash thumbnails are ~400 KB each; 50 MB is safe on all tiers.
  static const int memoryImageMaxBytes = 50 * 1024 * 1024;

  // --- Disk image cache (PrismCacheManager / flutter_cache_manager) ---
  /// Maximum number of image files on disk.
  static const int diskMaxObjects = 500;

  /// How long a cached file is considered fresh.
  /// Unsplash CDN URLs are stable; 7 days balances freshness vs. disk growth.
  static const Duration diskStalePeriod = Duration(days: 7);

  // --- Favorites pinned image cache (FavoritesCacheManager) ---
  /// Effectively unbounded — favorite thumbnails are pinned/evicted
  /// explicitly on favorite/unfavorite, not by LRU cleanup.
  static const int favoritesDiskMaxObjects = 100000;

  /// Long-lived: favorited images shouldn't expire just from being old.
  static const Duration favoritesDiskStalePeriod = Duration(days: 365);

  // --- Hive favorites box ---
  static const String favoritesBoxName = 'favorites';

  // --- Hive viewed photos box ---
  static const String viewedPhotosBoxName = 'viewed_photos';
}
