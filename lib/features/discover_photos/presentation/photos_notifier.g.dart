// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photos_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(photosDataSource)
final photosDataSourceProvider = PhotosDataSourceProvider._();

final class PhotosDataSourceProvider
    extends
        $FunctionalProvider<
          PhotosDataSource,
          PhotosDataSource,
          PhotosDataSource
        >
    with $Provider<PhotosDataSource> {
  PhotosDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photosDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photosDataSourceHash();

  @$internal
  @override
  $ProviderElement<PhotosDataSource> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PhotosDataSource create(Ref ref) {
    return photosDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotosDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotosDataSource>(value),
    );
  }
}

String _$photosDataSourceHash() => r'5fbe71d029f45e2982d303b45b6821d7d6ff2e68';

@ProviderFor(photosRepository)
final photosRepositoryProvider = PhotosRepositoryProvider._();

final class PhotosRepositoryProvider
    extends
        $FunctionalProvider<
          PhotosRepository,
          PhotosRepository,
          PhotosRepository
        >
    with $Provider<PhotosRepository> {
  PhotosRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photosRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photosRepositoryHash();

  @$internal
  @override
  $ProviderElement<PhotosRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PhotosRepository create(Ref ref) {
    return photosRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PhotosRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PhotosRepository>(value),
    );
  }
}

String _$photosRepositoryHash() => r'068a04e8a7e3ee9559fd003a5c89281b44506461';

@ProviderFor(PhotosNotifier)
final photosProvider = PhotosNotifierProvider._();

final class PhotosNotifierProvider
    extends $AsyncNotifierProvider<PhotosNotifier, PhotosState> {
  PhotosNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'photosProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$photosNotifierHash();

  @$internal
  @override
  PhotosNotifier create() => PhotosNotifier();
}

String _$photosNotifierHash() => r'bc507d4d2c8378b27d28994461de517dbd9b61d8';

abstract class _$PhotosNotifier extends $AsyncNotifier<PhotosState> {
  FutureOr<PhotosState> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<PhotosState>, PhotosState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<PhotosState>, PhotosState>,
              AsyncValue<PhotosState>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
