import 'dart:async';

import 'package:gal/gal.dart';

import '../../../core/errors/app_exception.dart';
import 'download_datasource.dart';
import 'photo_detail_model.dart';
import 'photo_resolution.dart';

class DownloadRepository {
  const DownloadRepository({required DownloadDataSource dataSource})
      : _dataSource = dataSource;

  final DownloadDataSource _dataSource;

  Future<void> downloadPhoto({
    required PhotoDetailModel photo,
    required PhotoResolution resolution,
  }) async {
    final hasAccess = await Gal.hasAccess() || await Gal.requestAccess();
    if (!hasAccess) {
      throw const PermissionException(
        message: 'Photo library access denied.',
      );
    }

    // Best-effort: registering the download with Unsplash shouldn't block
    // the user from actually getting their photo if this ping fails.
    unawaited(
      _dataSource.registerDownload(photo.links.downloadLocation).catchError(
            (_) {},
          ),
    );

    final bytes = await _dataSource.downloadBytes(
      resolution.urlFrom(photo.urls),
    );

    try {
      await Gal.putImageBytes(bytes, name: 'prism_${photo.id}');
    } on GalException catch (e) {
      throw UnknownException(message: e.type.message);
    }
  }
}
