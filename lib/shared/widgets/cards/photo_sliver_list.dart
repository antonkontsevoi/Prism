import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import '../../../core/utils/layout_utils.dart';
import '../../../features/discover_photos/data/photo_model.dart';
import 'photo_card_grid.dart';
import 'photo_card_list.dart';

class PhotoSliverList extends StatelessWidget {
  const PhotoSliverList({
    super.key,
    required this.photos,
    required this.viewIndex,
    required this.onTap,
    this.cacheManager,
  });

  final List<PhotoModel> photos;
  final int viewIndex;
  final void Function(PhotoModel photo) onTap;
  final BaseCacheManager? cacheManager;

  @override
  Widget build(BuildContext context) {
    final tablet = isTablet(context);
    final size = MediaQuery.sizeOf(context);
    final landscape = size.width > size.height;

    int crossAxisCount;
    if (!tablet) {
      crossAxisCount = 2;
    } else if (landscape) {
      crossAxisCount = 4;
    } else {
      crossAxisCount = 3;
    }

    if (viewIndex == 0 || tablet) {
      return SliverPadding(
        padding: const EdgeInsets.all(16),
        sliver: SliverGrid(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              final photo = photos[index];
              return PhotoCardGrid(
                imageUrl: photo.urls.small,
                title: photo.user.name,
                subtitle: photo.description ?? photo.altDescription ?? '',
                placeholderColor: photo.color,
                onTap: () => onTap(photo),
                cacheManager: cacheManager,
              );
            },
            childCount: photos.length,
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            final photo = photos[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: PhotoCardList(
                imageUrl: photo.urls.small,
                title: photo.user.name,
                subtitle: photo.description ?? photo.altDescription ?? '',
                placeholderColor: photo.color,
                onTap: () => onTap(photo),
                cacheManager: cacheManager,
              ),
            );
          },
          childCount: photos.length,
        ),
      ),
    );
  }
}
