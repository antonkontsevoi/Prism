// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'viewed_photos_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(viewedPhotosBox)
final viewedPhotosBoxProvider = ViewedPhotosBoxProvider._();

final class ViewedPhotosBoxProvider
    extends
        $FunctionalProvider<
          AsyncValue<Box<bool>>,
          Box<bool>,
          FutureOr<Box<bool>>
        >
    with $FutureModifier<Box<bool>>, $FutureProvider<Box<bool>> {
  ViewedPhotosBoxProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewedPhotosBoxProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewedPhotosBoxHash();

  @$internal
  @override
  $FutureProviderElement<Box<bool>> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<Box<bool>> create(Ref ref) {
    return viewedPhotosBox(ref);
  }
}

String _$viewedPhotosBoxHash() => r'38978a328ca7e1d96767db6a798e368904c67a16';

@ProviderFor(viewedPhotosDataSource)
final viewedPhotosDataSourceProvider = ViewedPhotosDataSourceProvider._();

final class ViewedPhotosDataSourceProvider
    extends
        $FunctionalProvider<
          AsyncValue<ViewedPhotosDataSource>,
          ViewedPhotosDataSource,
          FutureOr<ViewedPhotosDataSource>
        >
    with
        $FutureModifier<ViewedPhotosDataSource>,
        $FutureProvider<ViewedPhotosDataSource> {
  ViewedPhotosDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewedPhotosDataSourceProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewedPhotosDataSourceHash();

  @$internal
  @override
  $FutureProviderElement<ViewedPhotosDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ViewedPhotosDataSource> create(Ref ref) {
    return viewedPhotosDataSource(ref);
  }
}

String _$viewedPhotosDataSourceHash() =>
    r'de27bab1c4f9249c3fbc622862878e428835bdd9';

@ProviderFor(viewedPhotosRepository)
final viewedPhotosRepositoryProvider = ViewedPhotosRepositoryProvider._();

final class ViewedPhotosRepositoryProvider
    extends
        $FunctionalProvider<
          AsyncValue<ViewedPhotosRepository>,
          ViewedPhotosRepository,
          FutureOr<ViewedPhotosRepository>
        >
    with
        $FutureModifier<ViewedPhotosRepository>,
        $FutureProvider<ViewedPhotosRepository> {
  ViewedPhotosRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewedPhotosRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewedPhotosRepositoryHash();

  @$internal
  @override
  $FutureProviderElement<ViewedPhotosRepository> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<ViewedPhotosRepository> create(Ref ref) {
    return viewedPhotosRepository(ref);
  }
}

String _$viewedPhotosRepositoryHash() =>
    r'd4792253948aa96bcbd16bb1b23047b83eda9052';

@ProviderFor(ViewedPhotosNotifier)
final viewedPhotosProvider = ViewedPhotosNotifierProvider._();

final class ViewedPhotosNotifierProvider
    extends $AsyncNotifierProvider<ViewedPhotosNotifier, int> {
  ViewedPhotosNotifierProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'viewedPhotosProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$viewedPhotosNotifierHash();

  @$internal
  @override
  ViewedPhotosNotifier create() => ViewedPhotosNotifier();
}

String _$viewedPhotosNotifierHash() =>
    r'9b8bafefa4735766b4136da77759358bb12252bb';

abstract class _$ViewedPhotosNotifier extends $AsyncNotifier<int> {
  FutureOr<int> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<int>, int>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, int>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
