import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/errors/app_exception.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/prism_colors.dart';
import '../../../core/utils/debounce_mixin.dart';
import '../../../core/utils/layout_utils.dart';
import '../../../core/utils/scroll_to_top_mixin.dart';
import '../../../shared/widgets/connectivity/offline_view.dart';
import '../../../shared/widgets/prism_widgets.dart';
import 'photos_notifier.dart';

const _kTags = [
  'Featured',
  'Wallpapers',
  'Nature',
  'Textures',
  'Film',
  'Architecture',
  'Street',
  'Experimental',
  'Travel',
  'People',
];

const _kViewItems = [
  ViewToggleItem(icon: Icons.grid_view_rounded, tooltip: 'Grid view'),
  ViewToggleItem(icon: Icons.view_agenda_outlined, tooltip: 'List view'),
];

class DiscoverScreen extends ConsumerStatefulWidget {
  const DiscoverScreen({super.key});

  @override
  ConsumerState<DiscoverScreen> createState() => _DiscoverScreenState();
}

class _DiscoverScreenState
    extends ConsumerState<DiscoverScreen>
    with ScrollToTopMixin, DebounceMixin {
  final _searchController = TextEditingController();
  int _viewIndex = 0;

  @override
  void initState() {
    super.initState();
    scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 300) {
      _loadMore();
    }
  }

  bool _onScrollNotification(ScrollNotification notification) {
    if (notification is UserScrollNotification) {
      FocusScope.of(context).unfocus();
    }
    return false;
  }

  void _loadMore() {
    final value = ref.read(photosProvider).value;
    if (value == null || value.isLoadingMore || !value.hasMore) return;
    ref.read(photosProvider.notifier).loadMore();
  }

  void _onTagSelected(String tag) {
    cancelDebounce();
    _searchController.clear();
    ref.read(photosProvider.notifier).selectTag(tag);
  }

  void _onSearchChanged(String value) {
    debounce(() => ref.read(photosProvider.notifier).search(value));
  }

  Future<void> _onRefresh() => ref.read(photosProvider.notifier).refresh();

  PreferredSizeWidget _buildTabletAppBar(
    BuildContext context, {
    required bool showSearch,
  }) {
    final colors = context.colors;
    return AppBar(
      title: Text(
        'Discovery',
        style: AppTextStyles.headline.copyWith(color: colors.primary),
      ),
      centerTitle: false,
      titleSpacing: 24,
      actions: [
        if (showSearch)
          SizedBox(
            width: 280,
            height: 40,
            child: PrismSearchField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              hint: 'Search photos...',
            ),
          ),
        const SizedBox(width: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final photosState = ref.watch(photosProvider);
    final selectedTag = photosState.value == null
        ? 'Featured'
        : photosState.value!.selectedTag;
    final isLoadingMore = photosState.value?.isLoadingMore ?? false;
    final bgColor = Theme.of(context).scaffoldBackgroundColor;
    final isIOS = Theme.of(context).platform == TargetPlatform.iOS;
    final tablet = isTablet(context);
    final bottomPadding = MediaQuery.paddingOf(context).bottom;
    final isOfflineEmpty =
        photosState.hasError && photosState.error is NetworkException;

    final scrollView = CustomScrollView(
      controller: scrollController,
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        if (isIOS && !isOfflineEmpty)
          CupertinoSliverRefreshControl(onRefresh: _onRefresh),
        if (!tablet && !isOfflineEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
              child: PrismSearchField(
                controller: _searchController,
                onChanged: _onSearchChanged,
              ),
            ),
          ),
        if (!isOfflineEmpty)
          SliverPersistentHeader(
            pinned: true,
            delegate: _TagsHeaderDelegate(
              tags: _kTags,
              selectedTag: selectedTag,
              onTagSelected: _onTagSelected,
              viewIndex: tablet ? null : _viewIndex,
              onViewChanged:
                  tablet ? null : (i) => setState(() => _viewIndex = i),
              backgroundColor: bgColor,
            ),
          ),
        photosState.when(
          loading: () => const SliverFillRemaining(
            child: Center(child: PrismLoadingIndicator()),
          ),
          error: (error, _) => SliverFillRemaining(
            child: error is NetworkException
                ? OfflineView(
                    message: error.userMessage,
                    onRetry: () =>
                        ref.read(photosProvider.notifier).refresh(),
                  )
                : Center(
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
                              ref.read(photosProvider.notifier).refresh(),
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  ),
          ),
          data: (state) {
            if (state.isRefreshing) {
              return const SliverFillRemaining(
                child: Center(child: PrismLoadingIndicator()),
              );
            }
            if (state.photos.isEmpty) {
              return const SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.image_search, size: 56),
                      SizedBox(height: 12),
                      Text('No images found'),
                    ],
                  ),
                ),
              );
            }
            return PhotoSliverList(
              photos: state.photos,
              viewIndex: _viewIndex,
              onTap: (photo) => context.push('/discover/photo/${photo.id}'),
            );
          },
        ),
        if (isLoadingMore)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: PrismLoadingIndicator()),
            ),
          ),
        SliverPadding(
          padding: EdgeInsets.only(bottom: bottomPadding),
        ),
      ],
    );

    return Scaffold(
      appBar: tablet
          ? _buildTabletAppBar(context, showSearch: !isOfflineEmpty)
          : PrismAppBar(title: 'Discover', onTitleTap: scrollToTop),
      body: SafeArea(
        top: false,
        bottom: false,
        child: NotificationListener<ScrollNotification>(
          onNotification: _onScrollNotification,
          child: isIOS
              ? scrollView
              : RefreshIndicator(
                  onRefresh: _onRefresh,
                  child: scrollView,
                ),
        ),
      ),
    );
  }
}

class _TagsHeaderDelegate extends SliverPersistentHeaderDelegate {
  const _TagsHeaderDelegate({
    required this.tags,
    required this.selectedTag,
    required this.onTagSelected,
    this.viewIndex,
    this.onViewChanged,
    required this.backgroundColor,
  });

  final List<String> tags;
  final String? selectedTag;
  final ValueChanged<String> onTagSelected;
  final int? viewIndex;
  final ValueChanged<int>? onViewChanged;
  final Color backgroundColor;

  static const _height = 52.0;

  @override
  double get minExtent => _height;

  @override
  double get maxExtent => _height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    return ColoredBox(
      color: backgroundColor,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Expanded(
              child: TagScrollRow(
                tags: tags,
                selectedTag: selectedTag,
                onTagSelected: onTagSelected,
              ),
            ),
            if (viewIndex != null && onViewChanged != null)
              Padding(
                padding: const EdgeInsets.only(right: 16),
                child: SizedBox(
                  width: 100,
                  child: ViewToggle(
                    items: _kViewItems,
                    selectedIndex: viewIndex!,
                    onChanged: onViewChanged!,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_TagsHeaderDelegate old) =>
      old.selectedTag != selectedTag ||
      old.viewIndex != viewIndex ||
      old.backgroundColor != backgroundColor ||
      old.tags != tags;
}
