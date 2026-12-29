// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photo_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PhotoModel _$PhotoModelFromJson(Map<String, dynamic> json) => _PhotoModel(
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
  user: PhotoUser.fromJson(json['user'] as Map<String, dynamic>),
  links: PhotoLinks.fromJson(json['links'] as Map<String, dynamic>),
);

Map<String, dynamic> _$PhotoModelToJson(_PhotoModel instance) =>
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
    };

_PhotoUrls _$PhotoUrlsFromJson(Map<String, dynamic> json) => _PhotoUrls(
  raw: json['raw'] as String,
  full: json['full'] as String,
  regular: json['regular'] as String,
  small: json['small'] as String,
  thumb: json['thumb'] as String,
);

Map<String, dynamic> _$PhotoUrlsToJson(_PhotoUrls instance) =>
    <String, dynamic>{
      'raw': instance.raw,
      'full': instance.full,
      'regular': instance.regular,
      'small': instance.small,
      'thumb': instance.thumb,
    };

_PhotoUser _$PhotoUserFromJson(Map<String, dynamic> json) => _PhotoUser(
  id: json['id'] as String,
  username: json['username'] as String,
  name: json['name'] as String,
  profileImage: ProfileImage.fromJson(
    json['profile_image'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$PhotoUserToJson(_PhotoUser instance) =>
    <String, dynamic>{
      'id': instance.id,
      'username': instance.username,
      'name': instance.name,
      'profile_image': instance.profileImage,
    };

_ProfileImage _$ProfileImageFromJson(Map<String, dynamic> json) =>
    _ProfileImage(
      small: json['small'] as String,
      medium: json['medium'] as String,
      large: json['large'] as String,
    );

Map<String, dynamic> _$ProfileImageToJson(_ProfileImage instance) =>
    <String, dynamic>{
      'small': instance.small,
      'medium': instance.medium,
      'large': instance.large,
    };

_PhotoLinks _$PhotoLinksFromJson(Map<String, dynamic> json) => _PhotoLinks(
  self: json['self'] as String,
  html: json['html'] as String,
  download: json['download'] as String,
  downloadLocation: json['download_location'] as String,
);

Map<String, dynamic> _$PhotoLinksToJson(_PhotoLinks instance) =>
    <String, dynamic>{
      'self': instance.self,
      'html': instance.html,
      'download': instance.download,
      'download_location': instance.downloadLocation,
    };
