// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_detail_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PhotoDetailModel _$PhotoDetailModelFromJson(Map<String, dynamic> json) =>
    _PhotoDetailModel(
      id: json['id'] as String,
      createdAt: json['created_at'] as String,
      updatedAt: json['updated_at'] as String?,
      width: (json['width'] as num).toInt(),
      height: (json['height'] as num).toInt(),
      color: json['color'] as String?,
      blurHash: json['blur_hash'] as String?,
      description: json['description'] as String?,
      altDescription: json['alt_description'] as String?,
      urls: PhotoUrls.fromJson(json['urls'] as Map<String, dynamic>),
      user: PhotoDetailUser.fromJson(json['user'] as Map<String, dynamic>),
      links: PhotoLinks.fromJson(json['links'] as Map<String, dynamic>),
      downloads: (json['downloads'] as num?)?.toInt(),
      tags:
          (json['tags'] as List<dynamic>?)
              ?.map((e) => PhotoTag.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      exif: json['exif'] == null
          ? null
          : PhotoExif.fromJson(json['exif'] as Map<String, dynamic>),
      location: json['location'] == null
          ? null
          : PhotoDetailLocation.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$PhotoDetailModelToJson(_PhotoDetailModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt,
      'updated_at': instance.updatedAt,
      'width': instance.width,
      'height': instance.height,
      'color': instance.color,
      'blur_hash': instance.blurHash,
      'description': instance.description,
      'alt_description': instance.altDescription,
      'urls': instance.urls,
      'user': instance.user,
      'links': instance.links,
      'downloads': instance.downloads,
      'tags': instance.tags,
      'exif': instance.exif,
      'location': instance.location,
    };

_PhotoDetailUser _$PhotoDetailUserFromJson(Map<String, dynamic> json) =>
    _PhotoDetailUser(
      id: json['id'] as String,
      username: json['username'] as String,
      name: json['name'] as String,
      profileImage: ProfileImage.fromJson(
        json['profile_image'] as Map<String, dynamic>,
      ),
      bio: json['bio'] as String?,
      location: json['location'] as String?,
    );

Map<String, dynamic> _$PhotoDetailUserToJson(_PhotoDetailUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'profile_image': instance.profileImage,
      'bio': instance.bio,
      'location': instance.location,
    };

_PhotoExif _$PhotoExifFromJson(Map<String, dynamic> json) => _PhotoExif(
  make: json['make'] as String?,
  model: json['model'] as String?,
  name: json['name'] as String?,
  exposureTime: json['exposure_time'] as String?,
  aperture: json['aperture'] as String?,
  focalLength: json['focal_length'] as String?,
  iso: (json['iso'] as num?)?.toInt(),
);

Map<String, dynamic> _$PhotoExifToJson(_PhotoExif instance) =>
    <String, dynamic>{
      'make': instance.make,
      'model': instance.model,
      'name': instance.name,
      'exposure_time': instance.exposureTime,
      'aperture': instance.aperture,
      'focal_length': instance.focalLength,
      'iso': instance.iso,
    };

_PhotoDetailLocation _$PhotoDetailLocationFromJson(Map<String, dynamic> json) =>
    _PhotoDetailLocation(
      city: json['city'] as String?,
      country: json['country'] as String?,
    );

Map<String, dynamic> _$PhotoDetailLocationToJson(
  _PhotoDetailLocation instance,
) => <String, dynamic>{'city': instance.city, 'country': instance.country};

_PhotoTag _$PhotoTagFromJson(Map<String, dynamic> json) =>
    _PhotoTag(title: json['title'] as String);

Map<String, dynamic> _$PhotoTagToJson(_PhotoTag instance) => <String, dynamic>{
  'title': instance.title,
};
