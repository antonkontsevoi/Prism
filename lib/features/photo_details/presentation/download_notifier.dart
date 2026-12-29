import 'dart:async';

import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../core/network/dio_provider.dart';
import '../data/download_datasource.dart';
import '../data/download_repository.dart';
import '../data/photo_detail_model.dart';
import '../data/photo_resolution.dart';

part 'download_notifier.g.dart';

@riverpod
DownloadDataSource downloadDataSource(Ref ref) {
  return DownloadDataSourceImpl(
    assetDio: ref.watch(assetDioProvider),
    apiDio: ref.watch(dioProvider),
  );
}

@riverpod
DownloadRepository downloadRepository(Ref ref) {
  return DownloadRepository(dataSource: ref.watch(downloadDataSourceProvider));
}

@riverpod
class DownloadNotifier extends _$DownloadNotifier {
  @override
  FutureOr<void> build(String photoId) {}

  Future<void> download(PhotoDetailModel photo, PhotoResolution resolution) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(downloadRepositoryProvider).downloadPhoto(
            photo: photo,
            resolution: resolution,
          ),
    );
  }
}
