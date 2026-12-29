import '../../discover_photos/data/photo_model.dart';

enum PhotoResolution { large, medium, small }

extension PhotoResolutionX on PhotoResolution {
  String get label => switch (this) {
        PhotoResolution.large => 'Large',
        PhotoResolution.medium => 'Medium',
        PhotoResolution.small => 'Small',
      };

  String urlFrom(PhotoUrls urls) => switch (this) {
        PhotoResolution.large => urls.full,
        PhotoResolution.medium => urls.regular,
        PhotoResolution.small => urls.small,
      };
}
