// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'download_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(downloadDataSource)
final downloadDataSourceProvider = DownloadDataSourceProvider._();

final class DownloadDataSourceProvider
    extends
        $FunctionalProvider<
          DownloadDataSource,
          DownloadDataSource,
          DownloadDataSource
        >
    with $Provider<DownloadDataSource> {
  DownloadDataSourceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadDataSourceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadDataSourceHash();

  @$internal
  @override
  $ProviderElement<DownloadDataSource> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DownloadDataSource create(Ref ref) {
    return downloadDataSource(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DownloadDataSource value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DownloadDataSource>(value),
    );
  }
}

String _$downloadDataSourceHash() =>
    r'87f356969ffe3966475d7231dbf10c95cbbb88da';

@ProviderFor(downloadRepository)
final downloadRepositoryProvider = DownloadRepositoryProvider._();

final class DownloadRepositoryProvider
    extends
        $FunctionalProvider<
          DownloadRepository,
          DownloadRepository,
          DownloadRepository
        >
    with $Provider<DownloadRepository> {
  DownloadRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'downloadRepositoryProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$downloadRepositoryHash();

  @$internal
  @override
  $ProviderElement<DownloadRepository> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  DownloadRepository create(Ref ref) {
    return downloadRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DownloadRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DownloadRepository>(value),
    );
  }
}

String _$downloadRepositoryHash() =>
    r'c955f3429aeae3e04409e4d057ac9c788938b3f7';

@ProviderFor(DownloadNotifier)
final downloadProvider = DownloadNotifierFamily._();

final class DownloadNotifierProvider
    extends $AsyncNotifierProvider<DownloadNotifier, void> {
  DownloadNotifierProvider._({
    required DownloadNotifierFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'downloadProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$downloadNotifierHash();

  @override
  String toString() {
    return r'downloadProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  DownloadNotifier create() => DownloadNotifier();

  @override
  bool operator ==(Object other) {
    return other is DownloadNotifierProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$downloadNotifierHash() => r'77070fbce8db41eee6966bd7035dc8aeb9a40107';

final class DownloadNotifierFamily extends $Family
    with
        $ClassFamilyOverride<
          DownloadNotifier,
          AsyncValue<void>,
          void,
          FutureOr<void>,
          String
        > {
  DownloadNotifierFamily._()
    : super(
        retry: null,
        name: r'downloadProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  DownloadNotifierProvider call(String photoId) =>
      DownloadNotifierProvider._(argument: photoId, from: this);

  @override
  String toString() => r'downloadProvider';
}

abstract class _$DownloadNotifier extends $AsyncNotifier<void> {
  late final _$args = ref.$arg as String;
  String get photoId => _$args;

  FutureOr<void> build(String photoId);
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<void>, void>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<void>, void>,
              AsyncValue<void>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, () => build(_$args));
  }
}
