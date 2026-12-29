import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../core/network/dio_provider.dart';
import '../data/photo_model.dart';
import '../data/photos_datasource.dart';
import '../data/photos_repository.dart';

part 'photos_notifier.g.dart';

const _perPage = 20;

class PhotosState {
  const PhotosState({
    required this.photos,
    required this.selectedTag,
    this.isRefreshing = false,
    this.isLoadingMore = false,
    this.hasMore = true,
  });

  final List<PhotoModel> photos;
  final String? selectedTag;

  final bool isRefreshing;
  final bool isLoadingMore;
  final bool hasMore;

  PhotosState copyWith({
    List<PhotoModel>? photos,
    String? selectedTag,
    bool? isRefreshing,
    bool? isLoadingMore,
    bool? hasMore,
  }) => PhotosState(
    photos: photos ?? this.photos,
    selectedTag: selectedTag ?? this.selectedTag,
    isRefreshing: isRefreshing ?? this.isRefreshing,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    hasMore: hasMore ?? this.hasMore,
  );
}

@riverpod
PhotosDataSource photosDataSource(Ref ref) {
  return PhotosDataSourceImpl(dio: ref.watch(dioProvider));
}

@riverpod
PhotosRepository photosRepository(Ref ref) {
  return PhotosRepository(dataSource: ref.watch(photosDataSourceProvider));
}

@riverpod
class PhotosNotifier extends _$PhotosNotifier {
  int _currentPage = 1;
  var _currentTag = 'Featured';
  String? _currentQuery;

  // No chip represents a free-text search, so none should appear selected
  // while one is active.
  String? get _selectedTagForDisplay => _currentQuery == null ? _currentTag : null;

  @override
  Future<PhotosState> build() async {
    final photos = await _fetch(page: 1);

    return PhotosState(
      photos: photos,
      selectedTag: _selectedTagForDisplay,
      hasMore: photos.length >= _perPage,
    );
  }

  Future<List<PhotoModel>> _fetch({required int page}) {
    final repo = ref.read(photosRepositoryProvider);

    if (_currentQuery != null) {
      return repo.searchPhotos(
        query: _currentQuery!,
        page: page,
        perPage: _perPage,
      );
    }

    if (_currentTag == 'Featured') {
      return repo.getPhotos(page: page, perPage: _perPage);
    }

    return repo.searchPhotos(
      query: _currentTag.toLowerCase(),
      page: page,
      perPage: _perPage,
    );
  }

  Future<void> selectTag(String tag) async {
    _currentTag = tag;
    _currentQuery = null;
    _currentPage = 1;

    // Stay in AsyncData so selectedTag is immediately visible in the chip row.
    state = AsyncData(PhotosState(
      photos: const [],
      selectedTag: _selectedTagForDisplay,
      isRefreshing: true,
      hasMore: true,
    ));

    state = await AsyncValue.guard(() async {
      final photos = await _fetch(page: 1);
      return PhotosState(
        photos: photos,
        selectedTag: _selectedTagForDisplay,
        hasMore: photos.length >= _perPage,
      );
    });
  }

  Future<void> search(String query) async {
    final trimmed = query.trim();
    _currentQuery = trimmed.isEmpty ? null : trimmed;
    _currentPage = 1;

    state = AsyncData(PhotosState(
      photos: const [],
      selectedTag: _selectedTagForDisplay,
      isRefreshing: true,
      hasMore: true,
    ));

    state = await AsyncValue.guard(() async {
      final photos = await _fetch(page: 1);
      return PhotosState(
        photos: photos,
        selectedTag: _selectedTagForDisplay,
        hasMore: photos.length >= _perPage,
      );
    });
  }

  Future<void> loadMore() async {
    final current = state.value;
    if (current == null || current.isLoadingMore || !current.hasMore) return;

    final tagAtStart = _currentTag;
    final queryAtStart = _currentQuery;

    state = AsyncData(current.copyWith(isLoadingMore: true));
    try {
      final nextPage = _currentPage + 1;
      final more = await _fetch(page: nextPage);
      if (tagAtStart != _currentTag || queryAtStart != _currentQuery) return;

      _currentPage = nextPage;
      state = AsyncData(current.copyWith(
        photos: [...current.photos, ...more],
        isLoadingMore: false,
        hasMore: more.length >= _perPage,
      ));
    } catch (_) {
      if (tagAtStart != _currentTag || queryAtStart != _currentQuery) return;
      state = AsyncData(current.copyWith(isLoadingMore: false));
    }
  }

  Future<void> refresh() async {
    _currentPage = 1;

    state = AsyncData(PhotosState(
      photos: const [],
      selectedTag: _selectedTagForDisplay,
      isRefreshing: true,
      hasMore: true,
    ));

    state = await AsyncValue.guard(() async {
      final photos = await _fetch(page: 1);

      return PhotosState(
        photos: photos,
        selectedTag: _selectedTagForDisplay,
        hasMore: photos.length >= _perPage,
      );
    });
  }
}
