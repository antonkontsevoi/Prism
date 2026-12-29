// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_detail_notifier.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(photoDetail)
final photoDetailProvider = PhotoDetailFamily._();

final class PhotoDetailProvider
    extends
        $FunctionalProvider<
          AsyncValue<PhotoDetailModel>,
          PhotoDetailModel,
          FutureOr<PhotoDetailModel>
        >
    with $FutureModifier<PhotoDetailModel>, $FutureProvider<PhotoDetailModel> {
  PhotoDetailProvider._({
    required PhotoDetailFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'photoDetailProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$photoDetailHash();

  @override
  String toString() {
    return r'photoDetailProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $FutureProviderElement<PhotoDetailModel> $createElement(
    $ProviderPointer pointer,
  ) => $FutureProviderElement(pointer);

  @override
  FutureOr<PhotoDetailModel> create(Ref ref) {
    final argument = this.argument as String;
    return photoDetail(ref, argument);
  }

  @override
  bool operator ==(Object other) {
    return other is PhotoDetailProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$photoDetailHash() => r'87e75b7aed8c4d3b7940c86317896c3715e731a1';

final class PhotoDetailFamily extends $Family
    with $FunctionalFamilyOverride<FutureOr<PhotoDetailModel>, String> {
  PhotoDetailFamily._()
    : super(
        retry: null,
        name: r'photoDetailProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  PhotoDetailProvider call(String id) =>
      PhotoDetailProvider._(argument: id, from: this);

  @override
  String toString() => r'photoDetailProvider';
}
