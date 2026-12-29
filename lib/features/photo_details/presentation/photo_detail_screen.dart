import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/cache/prism_cache_manager.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/prism_colors.dart';
import '../../../core/utils/color_utils.dart';
import '../../../core/utils/layout_utils.dart';
import '../../../features/favorites/presentation/favorites_notifier.dart';
import '../../../features/profile/presentation/viewed_photos_notifier.dart';
import '../../../shared/mixins/hides_tablet_tab_bar.dart';
import '../../../shared/widgets/prism_widgets.dart';
import '../data/photo_detail_model.dart';
import '../data/photo_resolution.dart';
import 'download_notifier.dart';
import 'photo_detail_notifier.dart';

class PhotoDetailScreen extends ConsumerStatefulWidget {
  const PhotoDetailScreen({super.key, required this.photoId});

  final String photoId;

  @override
  ConsumerState<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends ConsumerState<PhotoDetailScreen>
    with HidesTabletTabBar<PhotoDetailScreen> {
  bool _viewRecorded = false;

  void _maybeRecordView(String photoId) {
    if (_viewRecorded) return;
    _viewRecorded = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(viewedPhotosProvider.notifier).recordView(photoId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final detailAsync = ref.watch(photoDetailProvider(widget.photoId));
    final bookmarkedIds = ref.watch(favoritedIdsProvider);

    return detailAsync.when(
      loading: () => Scaffold(
        appBar: const PrismAppBar(title: 'Details'),
        body: const SafeArea(
          top: false,
          bottom: false,
          child: Center(child: PrismLoadingIndicator()),
        ),
      ),
      error: (error, _) => Scaffold(
        appBar: const PrismAppBar(title: 'Details'),
        body: SafeArea(
          top: false,
          bottom: false,
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 48),
                  const SizedBox(height: 12),
                  Text(
                    error is AppException
                        ? error.userMessage
                        : error.toString(),
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () =>
                        ref.invalidate(photoDetailProvider(widget.photoId)),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      data: (photo) {
        _maybeRecordView(photo.id);

        final isBookmarked = bookmarkedIds.contains(photo.id);
        final size = MediaQuery.sizeOf(context);
        final tablet = isTablet(context);
        final landscape = size.width > size.height;
        final useTabletLayout = tablet && landscape;

        void toggleFavorite() {
          ref
              .read(favoritesProvider.notifier)
              .toggleFavorite(photo);
        }

        void share() {
          SharePlus.instance.share(ShareParams(
            text: 'Photo by ${photo.user.name} on Unsplash\n${photo.links.html}',
          ));
        }

        final favoriteIcon = Icon(
          isBookmarked ? Icons.favorite : Icons.favorite_border,
          color: isBookmarked ? AppColors.favoriteAccent : null,
        );

        final List<Widget> actions = useTabletLayout
            ? [
                IconButton(icon: favoriteIcon, onPressed: toggleFavorite),
                IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: share,
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: _DownloadButton(photo: photo, filled: true),
                ),
              ]
            : [
                IconButton(icon: const Icon(Icons.share), onPressed: share),
                IconButton(icon: favoriteIcon, onPressed: toggleFavorite),
                _DownloadButton(photo: photo, filled: false),
              ];

        return Scaffold(
          appBar: PrismAppBar(
            title: useTabletLayout ? 'Lumina' : 'Details',
            actions: actions,
          ),
          body: SafeArea(
            top: false,
            bottom: false,
            child: useTabletLayout
                ? _TabletLandscapeBody(photo: photo)
                : SingleChildScrollView(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.paddingOf(context).bottom,
                    ),
                    child: _PhotoDetailBody(photo: photo),
                  ),
          ),
        );
      },
    );
  }
}

class _DownloadButton extends ConsumerWidget {
  const _DownloadButton({required this.photo, required this.filled});

  final PhotoDetailModel photo;
  final bool filled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(downloadProvider(photo.id));
    final isLoading = state.isLoading;

    ref.listen(downloadProvider(photo.id), (previous, next) {
      if (next is AsyncError) {
        final error = next.error;
        final message = error is AppException
            ? error.userMessage
            : 'Download failed. Please try again.';
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(message)));
      } else if (previous is AsyncLoading && next is! AsyncError) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('Photo saved to your gallery.')),
          );
      }
    });

    void onSelected(PhotoResolution resolution) {
      ref
          .read(downloadProvider(photo.id).notifier)
          .download(photo, resolution);
    }

    final menuItems = PhotoResolution.values
        .map((r) => PopupMenuItem(value: r, child: Text(r.label)))
        .toList();

    if (filled) {
      return PopupMenuButton<PhotoResolution>(
        enabled: !isLoading,
        onSelected: onSelected,
        itemBuilder: (_) => menuItems,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: isLoading
                ? const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : const Text('Download', style: TextStyle(color: Colors.white)),
          ),
        ),
      );
    }

    return PopupMenuButton<PhotoResolution>(
      enabled: !isLoading,
      onSelected: onSelected,
      itemBuilder: (_) => menuItems,
      icon: isLoading
          ? const SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            )
          : const Icon(Icons.download_outlined),
    );
  }
}

// ── Tablet landscape ──────────────────────────────────────────────────────────

class _TabletLandscapeBody extends StatelessWidget {
  const _TabletLandscapeBody({required this.photo});

  final PhotoDetailModel photo;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 55,
          child: _FullHeightPhoto(photo: photo),
        ),
        Expanded(
          flex: 45,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.paddingOf(context).bottom,
            ),
            child: _PhotoDetailBody(photo: photo, showPhoto: false),
          ),
        ),
      ],
    );
  }
}

class _FullHeightPhoto extends StatelessWidget {
  const _FullHeightPhoto({required this.photo});

  final PhotoDetailModel photo;

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: photo.urls.regular,
      cacheManager: PrismCacheManager.instance,
      fit: BoxFit.cover,
      placeholder: (_, _) => ColoredBox(
        color: photo.color != null
            ? hexToColor(photo.color!)
            : AppColors.photoCardPlaceholder,
      ),
      errorWidget: (_, _, _) =>
          const ColoredBox(color: AppColors.photoCardPlaceholder),
    );
  }
}

// ── Phone / tablet portrait ───────────────────────────────────────────────────

class _PhotoDetailBody extends StatelessWidget {
  const _PhotoDetailBody({required this.photo, this.showPhoto = true});

  final PhotoDetailModel photo;
  final bool showPhoto;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final exif = photo.exif;
    final location = photo.location;
    final hasPhotoLocation =
        location != null && (location.city != null || location.country != null);
    final hasExif = exif != null && _hasAnyExifValue(exif);
    final description = photo.description;
    final altDescription = photo.altDescription;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showPhoto) _PhotoHeader(photo: photo),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AuthorRow(user: photo.user),
              if (hasPhotoLocation) ...[
                const SizedBox(height: 8),
                _PhotoLocationRow(location: location),
              ],
              if (photo.downloads != null) ...[
                const SizedBox(height: 4),
                _DownloadsRow(downloads: photo.downloads!),
              ],
              if (description != null || altDescription != null) ...[
                const SizedBox(height: 16),
                if (description != null)
                  Text(
                    description,
                    style:
                        AppTextStyles.headline.copyWith(color: colors.primary),
                  ),
                if (altDescription != null &&
                    altDescription != description) ...[
                  const SizedBox(height: 8),
                  Text(
                    altDescription,
                    style:
                        AppTextStyles.body.copyWith(color: colors.secondary),
                  ),
                ],
              ],
              if (photo.tags.isNotEmpty) ...[
                const SizedBox(height: 12),
                HashtagWrap(
                  tags: photo.tags.map((t) => t.title).toList(),
                ),
              ],
              if (hasExif) ...[
                const SizedBox(height: 24),
                Text(
                  'Camera info',
                  style: AppTextStyles.label.copyWith(color: colors.secondary),
                ),
                const SizedBox(height: 8),
                _ExifGrid(exif: exif),
              ],
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  bool _hasAnyExifValue(PhotoExif exif) =>
      exif.name != null ||
      exif.make != null ||
      exif.model != null ||
      exif.focalLength != null ||
      exif.aperture != null ||
      exif.iso != null ||
      exif.exposureTime != null;
}

class _PhotoHeader extends StatelessWidget {
  const _PhotoHeader({required this.photo});

  final PhotoDetailModel photo;

  @override
  Widget build(BuildContext context) {
    final isLandscape = photo.width > photo.height;
    final aspectRatio = isLandscape ? 16.0 / 9.0 : 4.0 / 5.0;

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: CachedNetworkImage(
        imageUrl: photo.urls.regular,
        cacheManager: PrismCacheManager.instance,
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
    );
  }
}

class _AuthorRow extends StatefulWidget {
  const _AuthorRow({required this.user});

  final PhotoDetailUser user;

  @override
  State<_AuthorRow> createState() => _AuthorRowState();
}

class _AuthorRowState extends State<_AuthorRow> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    final bio = widget.user.bio?.trim();
    final location = widget.user.location?.trim();
    final parts = [
      if (bio != null && bio.isNotEmpty) bio,
      if (location != null && location.isNotEmpty) location,
    ];
    final subtitle = parts.join('\n');

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CircleAvatar(
          radius: 20,
          backgroundImage: CachedNetworkImageProvider(
            widget.user.profileImage.medium,
            cacheManager: PrismCacheManager.instance,
          ),
          backgroundColor: AppColors.photoCardPlaceholder,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.user.name,
                style: AppTextStyles.body.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 2),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final textStyle =
                        AppTextStyles.caption.copyWith(color: colors.secondary);
                    final painter = TextPainter(
                      text: TextSpan(text: subtitle, style: textStyle),
                      maxLines: 2,
                      textDirection: Directionality.of(context),
                    )..layout(maxWidth: constraints.maxWidth);
                    final overflows = painter.didExceedMaxLines;

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subtitle,
                          style: textStyle,
                          maxLines: _isExpanded ? null : 2,
                          overflow:
                              _isExpanded ? null : TextOverflow.ellipsis,
                        ),
                        if (overflows) ...[
                          const SizedBox(height: 4),
                          GestureDetector(
                            onTap: () =>
                                setState(() => _isExpanded = !_isExpanded),
                            child: Text(
                              _isExpanded ? '(show less)' : '(show more)',
                              style: AppTextStyles.caption.copyWith(
                                color: colors.primary,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _PhotoLocationRow extends StatelessWidget {
  const _PhotoLocationRow({required this.location});

  final PhotoDetailLocation location;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final parts = [
      if (location.city != null) location.city!,
      if (location.country != null) location.country!,
    ];
    if (parts.isEmpty) return const SizedBox.shrink();

    return Row(
      children: [
        Icon(Icons.location_on_outlined, size: 16, color: colors.secondary),
        const SizedBox(width: 4),
        Text(
          parts.join(', '),
          style: AppTextStyles.caption.copyWith(color: colors.secondary),
        ),
      ],
    );
  }
}

class _DownloadsRow extends StatelessWidget {
  const _DownloadsRow({required this.downloads});

  final int downloads;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        Icon(Icons.download_outlined, size: 16, color: colors.secondary),
        const SizedBox(width: 4),
        Text(
          '${_formatNumber(downloads)} downloads',
          style: AppTextStyles.caption.copyWith(color: colors.secondary),
        ),
      ],
    );
  }

  String _formatNumber(int n) {
    final s = n.toString();
    final buffer = StringBuffer();
    for (var i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buffer.write(',');
      buffer.write(s[i]);
    }
    return buffer.toString();
  }
}

class _ExifGrid extends StatelessWidget {
  const _ExifGrid({required this.exif});

  final PhotoExif exif;

  @override
  Widget build(BuildContext context) {
    final cards = _buildCards();
    if (cards.isEmpty) return const SizedBox.shrink();

    final rows = <Widget>[];
    for (var i = 0; i < cards.length; i += 2) {
      if (rows.isNotEmpty) rows.add(const SizedBox(height: 8));
      rows.add(Row(
        children: [
          Expanded(child: cards[i]),
          const SizedBox(width: 8),
          Expanded(
            child: i + 1 < cards.length
                ? cards[i + 1]
                : const SizedBox.shrink(),
          ),
        ],
      ));
    }

    return Column(children: rows);
  }

  List<Widget> _buildCards() {
    final cards = <Widget>[];

    final cameraName = exif.name?.isNotEmpty == true
        ? exif.name!
        : [exif.make, exif.model]
            .where((v) => v != null && v.isNotEmpty)
            .join(' ');
    if (cameraName.isNotEmpty) {
      cards.add(PhotoParameterCard(label: 'Camera', value: cameraName));
    }

    if (exif.focalLength?.isNotEmpty == true) {
      cards.add(PhotoParameterCard(
          label: 'Focal Length', value: '${exif.focalLength}mm'));
    }

    if (exif.aperture?.isNotEmpty == true) {
      final aperture = double.tryParse(exif.aperture!);
      final display = aperture != null
          ? 'f/${aperture.toStringAsFixed(1)}'
          : 'f/${exif.aperture}';
      cards.add(PhotoParameterCard(label: 'Aperture', value: display));
    }

    if (exif.iso != null) {
      cards.add(
          PhotoParameterCard(label: 'ISO', value: exif.iso!.toString()));
    }

    if (exif.exposureTime?.isNotEmpty == true) {
      cards.add(PhotoParameterCard(
          label: 'Exposure',
          value: _formatExposure(exif.exposureTime!)));
    }

    return cards;
  }

  String _formatExposure(String raw) {
    final value = double.tryParse(raw);
    if (value == null) return raw;
    if (value >= 1) return '${value.toStringAsFixed(0)}s';
    final denom = (1 / value).round();
    return '1/$denom';
  }
}
