// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favorites_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(favoritesBox)
final favoritesBoxProvider = FavoritesBoxProvider._();

final class FavoritesBoxProvider
    extends
        $FunctionalProvider<
          AsyncValue<Box<String>>,
          Box<String>,
          FutureOr<Box<String>>
        >
    with $FutureModifier<Box<String>>, $FutureProvider<Box<String>> {
  FavoritesBoxProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesBoxProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesBoxHash();

  @$internal
  @override
  $FutureProviderElement<Box<String>> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<Box<String>> create(Ref ref) {
    return favoritesBox(ref);
  }
}

String _$favoritesBoxHash() => r'3002a16fc5d0d3f9c0aeb1ef6e360040e8835044';

@ProviderFor(favoritesDataSource)
final favoritesDataSourceProvider = FavoritesDataSourceProvider._();

final class FavoritesDataSourceProvider
    extends
        $FunctionalProvider<
          AsyncValue<FavoritesDataSource>,
          FavoritesDataSource,
          FutureOr<FavoritesDataSource>
        >
    with
        $FutureModifier<FavoritesDataSource>,
        $FutureProvider<FavoritesDataSource> {
  FavoritesDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesDataSourceHash();

  @$internal
  @override
  $FutureProviderElement<FavoritesDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FavoritesDataSource> create(Ref ref) {
    return favoritesDataSource(ref);
  }
}

String _$favoritesDataSourceHash() =>
    r'eaff726eb42ee56277a236723c8121f184604122';

@ProviderFor(favoritesRepository)
final favoritesRepositoryProvider = FavoritesRepositoryProvider._();

final class FavoritesRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<FavoritesRepository>,
          FavoritesRepository,
          FutureOr<FavoritesRepository>
        >
    with
        $FutureModifier<FavoritesRepository>,
        $FutureProvider<FavoritesRepository> {
  FavoritesRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<FavoritesRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<FavoritesRepository> create(Ref ref) {
    return favoritesRepository(ref);
  }
}

String _$favoritesRepositoryHash() =>
    r'04525f89aee2e01a0fa23532b3d837f3ef75f349';

@ProviderFor(FavoritesNotifier)
final favoritesProvider = FavoritesNotifierProvider._();

final class FavoritesNotifierProvider
    extends $AsyncNotifierProvider<FavoritesNotifier, List<PhotoDetailModel>> {
  FavoritesNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritesProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritesNotifierHash();

  @$internal
  @override
  FavoritesNotifier create() => FavoritesNotifier();
}

String _$favoritesNotifierHash() => r'89a19b0994dc45ddd6b1c434a8ad913f3eeaec61';

abstract class _$FavoritesNotifier
    extends $AsyncNotifier<List<PhotoDetailModel>> {
  FutureOr<List<PhotoDetailModel>> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref =
        this.ref
            as $Ref<AsyncValue<List<PhotoDetailModel>>, List<PhotoDetailModel>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<
                AsyncValue<List<PhotoDetailModel>>,
                List<PhotoDetailModel>
              >,
              AsyncValue<List<PhotoDetailModel>>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(favoritedIds)
final favoritedIdsProvider = FavoritedIdsProvider._();

final class FavoritedIdsProvider
    extends $FunctionalProvider<Set<String>, Set<String>, Set<String>>
    with $Provider<Set<String>> {
  FavoritedIdsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'favoritedIdsProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$favoritedIdsHash();

  @$internal
  @override
  $ProviderElement<Set<String>> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Set<String> create(Ref ref) {
    return favoritedIds(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Set<String> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Set<String>>(value),
    );
  }
}

String _$favoritedIdsHash() => r'ce26a4253769c99ce41d61d4af3e3938c972361b';
