import 'package:freezed_annotation/freezed_annotation.dart';
import '../../discover_photos/data/photo_model.dart';

part 'photo_detail_model.freezed.dart';
part 'photo_detail_model.g.dart';

@freezed
abstract class PhotoDetailModel with _$PhotoDetailModel {
  const factory PhotoDetailModel({
    required String id,
    @JsonKey(name: 'created_at') required String createdAt,
    @JsonKey(name: 'updated_at') String? updatedAt,
    required int width,
    required int height,
    String? color,
    @JsonKey(name: 'blur_hash') String? blurHash,
    String? description,
    @JsonKey(name: 'alt_description') String? altDescription,
    required PhotoUrls urls,
    required PhotoDetailUser user,
    required PhotoLinks links,
    int? downloads,
    @Default([]) List<PhotoTag> tags,
    PhotoExif? exif,
    PhotoDetailLocation? location,
  }) = _PhotoDetailModel;

  factory PhotoDetailModel.fromJson(Map<String, dynamic> json) =>
      _$PhotoDetailModelFromJson(json);
}

@freezed
abstract class PhotoDetailUser with _$PhotoDetailUser {
  const factory PhotoDetailUser({
    required String id,
    required String username,
    required String name,
    @JsonKey(name: 'profile_image') required ProfileImage profileImage,
    String? bio,
    String? location,
  }) = _PhotoDetailUser;

  factory PhotoDetailUser.fromJson(Map<String, dynamic> json) =>
      _$PhotoDetailUserFromJson(json);
}

@freezed
abstract class PhotoExif with _$PhotoExif {
  const factory PhotoExif({
    String? make,
    String? model,
    String? name,
    @JsonKey(name: 'exposure_time') String? exposureTime,
    String? aperture,
    @JsonKey(name: 'focal_length') String? focalLength,
    int? iso,
  }) = _PhotoExif;

  factory PhotoExif.fromJson(Map<String, dynamic> json) =>
      _$PhotoExifFromJson(json);
}

@freezed
abstract class PhotoDetailLocation with _$PhotoDetailLocation {
  const factory PhotoDetailLocation({
    String? city,
    String? country,
  }) = _PhotoDetailLocation;

  factory PhotoDetailLocation.fromJson(Map<String, dynamic> json) =>
      _$PhotoDetailLocationFromJson(json);
}

@freezed
abstract class PhotoTag with _$PhotoTag {
  const factory PhotoTag({
    required String title,
  }) = _PhotoTag;

  factory PhotoTag.fromJson(Map<String, dynamic> json) =>
      _$PhotoTagFromJson(json);
}

extension PhotoDetailModelX on PhotoDetailModel {
  PhotoModel toPhotoModel() => PhotoModel(
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        width: width,
        height: height,
        color: color,
        blurHash: blurHash,
        description: description,
        altDescription: altDescription,
        urls: urls,
        user: PhotoUser(
          id: user.id,
          username: user.username,
          name: user.name,
          profileImage: user.profileImage,
        ),
        links: links,
      );
}
