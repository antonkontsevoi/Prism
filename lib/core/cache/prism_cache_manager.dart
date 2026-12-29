import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'cache_constants.dart';

class PrismCacheManager extends CacheManager {
  static const String _cacheKey = 'prismImageCache';

  static final PrismCacheManager instance = PrismCacheManager._();

  PrismCacheManager._()
      : super(
          Config(
            _cacheKey,
            stalePeriod: CacheConstants.diskStalePeriod,
            maxNrOfCacheObjects: CacheConstants.diskMaxObjects,
          ),
        );
}
