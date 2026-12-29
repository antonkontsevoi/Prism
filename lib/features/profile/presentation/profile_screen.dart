import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/cache/favorites_cache_manager.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/utils/layout_utils.dart';
import '../../../core/utils/scroll_to_top_mixin.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/prism_colors.dart';
import '../../../core/utils/color_utils.dart';
import '../../favorites/presentation/favorites_notifier.dart';
import '../../discover_photos/data/photo_model.dart';
import '../../photo_details/data/photo_detail_model.dart';
import '../../../shared/widgets/prism_widgets.dart';
import 'viewed_photos_notifier.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen>
    with ScrollToTopMixin {
  @override
  Widget build(BuildContext context) {
    final bookmarksAsync = ref.watch(favoritesProvider);
    final viewedAsync = ref.watch(viewedPhotosProvider);
    final colors = context.colors;
    final tablet = isTablet(context);

    final bookmarkCount = bookmarksAsync.maybeWhen(
      data: (list) => list.length,
      orElse: () => 0,
    );
    final viewedCount = viewedAsync.maybeWhen(
      data: (count) => count,
      orElse: () => 0,
    );
    final recentFavourites = bookmarksAsync.maybeWhen(
      data: (list) => list.take(6).map((p) => p.toPhotoModel()).toList(),
      orElse: () => <PhotoModel>[],
    );

    if (tablet) {
      return Scaffold(
        appBar: PrismAppBar(
          title: 'Lumina',
          actions: [
            IconButton(
              icon: const Icon(Icons.dark_mode_outlined),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.notifications_outlined),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.settings_outlined),
              onPressed: () {},
            ),
            const SizedBox(width: 8),
          ],
        ),
        body: SafeArea(
          top: false,
          bottom: false,
          child: SingleChildScrollView(
            controller: scrollController,
            padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
            child: Padding(
              padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _TabletProfileHeader(colors: colors),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: _ProfileStatCard(
                        label: 'FAVOURITE\nPHOTOS',
                        value: bookmarkCount.toString(),
                        icon: Icons.favorite,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ProfileStatCard(
                        label: 'PHOTOS\nVIEWED',
                        value: viewedCount.toString(),
                        icon: Icons.visibility_outlined,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 32),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 220,
                      child: _AccountSettingsSection(colors: colors),
                    ),
                    const SizedBox(width: 32),
                    if (recentFavourites.isNotEmpty)
                      Expanded(
                        child: _TabletRecentFavourites(
                          photos: recentFavourites,
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
        ),
      );
    }

    return Scaffold(
      appBar: PrismAppBar(title: 'Profile', onTitleTap: scrollToTop),
      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          controller: scrollController,
          padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 32),
            CircleAvatar(
              radius: 40,
              backgroundColor: colors.tertiary,
              child: Icon(Icons.person, size: 40, color: colors.secondary),
            ),
            const SizedBox(height: 16),
            Text(
              'Your Profile',
              style: AppTextStyles.headline.copyWith(color: colors.primary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Expanded(
                    child: _ProfileStatCard(
                      label: 'FAVOURITE\nPHOTOS',
                      value: bookmarkCount.toString(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _ProfileStatCard(
                      label: 'PHOTOS\nVIEWED',
                      value: viewedCount.toString(),
                    ),
                  ),
                ],
              ),
            ),
            if (recentFavourites.isNotEmpty) ...[
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  children: [
                    Text(
                      'RECENT FAVOURITES',
                      style: AppTextStyles.label.copyWith(
                        color: colors.secondary,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () => context.push('/profile/favorites'),
                      child: Row(
                        children: [
                          Text(
                            'Show all',
                            style: AppTextStyles.caption
                                .copyWith(color: colors.primary),
                          ),
                          Icon(
                            Icons.chevron_right,
                            size: 16,
                            color: colors.primary,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 160,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 24),
                  itemCount: recentFavourites.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, index) => _RecentFavouriteThumbnail(
                    photo: recentFavourites[index],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
      ),
    );
  }
}

// ── Tablet widgets ────────────────────────────────────────────────────────────

class _TabletProfileHeader extends StatelessWidget {
  const _TabletProfileHeader({required this.colors});

  final PrismColors colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: ColoredBox(
                color: colors.tertiary,
                child: SizedBox(
                  width: 100,
                  height: 100,
                  child: Icon(Icons.person, size: 56, color: colors.secondary),
                ),
              ),
            ),
            Positioned(
              right: 6,
              bottom: 6,
              child: Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  color: colors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.edit, size: 14, color: colors.onPrimary),
              ),
            ),
          ],
        ),
        const SizedBox(width: 24),
        Text(
          'Your Profile',
          style: AppTextStyles.headline.copyWith(
            fontSize: 28,
            color: colors.primary,
          ),
        ),
      ],
    );
  }
}

class _AccountSettingsSection extends StatelessWidget {
  const _AccountSettingsSection({required this.colors});

  final PrismColors colors;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Account Settings',
          style: AppTextStyles.headline.copyWith(
            fontSize: 18,
            color: colors.primary,
          ),
        ),
        const SizedBox(height: 8),
        _SettingsItem(
          icon: Icons.logout,
          label: 'Log Out',
          color: AppColors.favoriteAccent,
          onTap: () {},
        ),
      ],
    );
  }
}

class _SettingsItem extends StatelessWidget {
  const _SettingsItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Text(
              label,
              style: AppTextStyles.body.copyWith(color: color),
            ),
          ],
        ),
      ),
    );
  }
}

class _TabletRecentFavourites extends StatelessWidget {
  const _TabletRecentFavourites({required this.photos});

  final List<PhotoModel> photos;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Recent Favourites',
              style: AppTextStyles.headline.copyWith(
                fontSize: 18,
                color: colors.primary,
              ),
            ),
            const Spacer(),
            GestureDetector(
              onTap: () => context.push('/profile/favorites'),
              child: Text(
                'View All',
                style: AppTextStyles.caption.copyWith(color: colors.primary),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: photos.length,
          itemBuilder: (context, index) {
            final photo = photos[index];
            return GestureDetector(
              onTap: () =>
                  context.push('/profile/favorites/photo/${photo.id}'),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: photo.urls.small,
                  cacheManager: FavoritesCacheManager.instance,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => ColoredBox(
                    color: photo.color != null
                        ? hexToColor(photo.color!)
                        : AppColors.photoCardPlaceholder,
                  ),
                  errorWidget: (_, _, _) => const ColoredBox(
                    color: AppColors.photoCardPlaceholder,
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

// ── Shared widgets ────────────────────────────────────────────────────────────

class _ProfileStatCard extends StatelessWidget {
  const _ProfileStatCard({
    required this.label,
    required this.value,
    this.icon,
  });

  final String label;
  final String value;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: AppTextStyles.caption.copyWith(
                    color: colors.secondary,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  value,
                  style: AppTextStyles.headline.copyWith(color: colors.primary),
                ),
              ],
            ),
          ),
          if (icon != null)
            Icon(icon, size: 20, color: colors.secondary),
        ],
      ),
    );
  }
}

class _RecentFavouriteThumbnail extends StatelessWidget {
  const _RecentFavouriteThumbnail({required this.photo});

  final PhotoModel photo;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context.push('/profile/favorites/photo/${photo.id}'),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: CachedNetworkImage(
          imageUrl: photo.urls.small,
          cacheManager: FavoritesCacheManager.instance,
          width: 100,
          height: 160,
          fit: BoxFit.cover,
          placeholder: (_, _) => ColoredBox(
            color: photo.color != null
                ? hexToColor(photo.color!)
                : AppColors.photoCardPlaceholder,
          ),
          errorWidget: (_, _, _) => const ColoredBox(
            color: AppColors.photoCardPlaceholder,
          ),
        ),
      ),
    );
  }
}
