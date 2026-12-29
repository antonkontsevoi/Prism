import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/cache/favorites_cache_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/utils/layout_utils.dart';
import '../../../core/utils/scroll_to_top_mixin.dart';
import '../../../shared/widgets/prism_widgets.dart';
import '../../photo_details/data/photo_detail_model.dart';
import 'favorites_notifier.dart';

const _kViewItems = [
  ViewToggleItem(icon: Icons.grid_view_rounded, tooltip: 'Grid view'),
  ViewToggleItem(icon: Icons.view_agenda_outlined, tooltip: 'List view'),
];

class FavoritesScreen extends ConsumerStatefulWidget {
  const FavoritesScreen({super.key});

  @override
  ConsumerState<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends ConsumerState<FavoritesScreen>
    with ScrollToTopMixin {
  int _viewIndex = 0;

  @override
  Widget build(BuildContext context) {
    final favoritesAsync = ref.watch(favoritesProvider);

    return Scaffold(
      appBar: PrismAppBar(
        title: 'Favourites',
        onTitleTap: scrollToTop,
        actions: isTablet(context)
            ? null
            : [
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: SizedBox(
                    width: 100,
                    height: 32,
                    child: ViewToggle(
                      items: _kViewItems,
                      selectedIndex: _viewIndex,
                      onChanged: (i) => setState(() => _viewIndex = i),
                    ),
                  ),
                ),
              ],
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: favoritesAsync.when(
        loading: () => const Center(child: PrismLoadingIndicator()),
        error: (error, _) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.error_outline, size: 48),
              const SizedBox(height: 12),
              Text(
                error is AppException ? error.userMessage : error.toString(),
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
        data: (photos) {
          if (photos.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_border, size: 56),
                  SizedBox(height: 12),
                  Text('No favourites yet'),
                ],
              ),
            );
          }

          final bottomPadding = MediaQuery.paddingOf(context).bottom;
          return CustomScrollView(
            controller: scrollController,
            slivers: [
              PhotoSliverList(
                photos: photos.map((p) => p.toPhotoModel()).toList(),
                viewIndex: _viewIndex,
                onTap: (photo) =>
                    context.push('/profile/favorites/photo/${photo.id}'),
                cacheManager: FavoritesCacheManager.instance,
              ),
              SliverPadding(
                padding: EdgeInsets.only(bottom: bottomPadding),
              ),
            ],
          );
        },
        ),
      ),
    );
  }
}
