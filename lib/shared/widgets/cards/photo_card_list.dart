import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import '../../../core/cache/prism_cache_manager.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/utils/color_utils.dart';

class PhotoCardList extends StatelessWidget {
  const PhotoCardList({
    super.key,
    required this.imageUrl,
    required this.title,
    required this.subtitle,
    this.placeholderColor,
    this.onTap,
    this.cacheManager,
  });

  final String imageUrl;
  final String title;
  final String subtitle;
  final String? placeholderColor;
  final VoidCallback? onTap;
  final BaseCacheManager? cacheManager;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 16 / 9,
      child: GestureDetector(
        onTap: onTap,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: imageUrl,
                cacheManager: cacheManager ?? PrismCacheManager.instance,
                fit: BoxFit.cover,
                placeholder: (_, _) => ColoredBox(
                  color: placeholderColor != null
                      ? hexToColor(placeholderColor!)
                      : AppColors.photoCardPlaceholder,
                ),
                errorWidget: (_, _, _) => const ColoredBox(
                  color: AppColors.photoCardPlaceholder,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      stops: const [0.4, 1.0],
                      colors: const [
                        Colors.transparent,
                        AppColors.photoCardOverlay,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 12,
                left: 12,
                right: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      title,
                      style: AppTextStyles.photoCardTitle,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: AppTextStyles.photoCardSubtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
