import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prism/features/favorites/presentation/favorites_notifier.dart';
import 'package:prism/features/photo_details/data/photo_detail_model.dart';
import 'package:prism/features/discover_photos/data/photo_model.dart';
import 'package:prism/features/discover_photos/data/photos_datasource.dart';
import 'package:prism/features/discover_photos/data/photos_repository.dart';
import 'package:prism/features/discover_photos/presentation/photos_notifier.dart';
import 'package:prism/main.dart';

class _FakePhotosDataSource implements PhotosDataSource {
  @override
  Future<List<PhotoModel>> getPhotos({
    required int page,
    required int perPage,
  }) async =>
      const [];

  @override
  Future<List<PhotoModel>> searchPhotos({
    required String query,
    required int page,
    required int perPage,
  }) async =>
      const [];

  @override
  Future<PhotoDetailModel> getPhoto(String id) =>
      throw UnimplementedError('not needed in smoke test');
}

void main() {
  testWidgets('App starts and shows Discover screen', (WidgetTester tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          photosRepositoryProvider.overrideWithValue(
            PhotosRepository(dataSource: _FakePhotosDataSource()),
          ),
          // Prevents Hive initialization in tests — short-circuits the
          // favoritesNotifier → favoritesBox chain.
          favoritedIdsProvider.overrideWithValue(const {}),
        ],
        child: const PrismApp(),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Discover'), findsOneWidget);
  });
}
