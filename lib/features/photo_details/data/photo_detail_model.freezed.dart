// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_detail_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PhotoDetailModel {

 String get id;@JsonKey(name: 'created_at') String get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt; int get width; int get height; String? get color;@JsonKey(name: 'blur_hash') String? get blurHash; String? get description;@JsonKey(name: 'alt_description') String? get altDescription; PhotoUrls get urls; PhotoDetailUser get user; PhotoLinks get links; int? get downloads; List<PhotoTag> get tags; PhotoExif? get exif; PhotoDetailLocation? get location;
/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoDetailModelCopyWith<PhotoDetailModel> get copyWith => _$PhotoDetailModelCopyWithImpl<PhotoDetailModel>(this as PhotoDetailModel, _$identity);

  /// Serializes this PhotoDetailModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.color, color) || other.color == color)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash)&&(identical(other.description, description) || other.description == description)&&(identical(other.altDescription, altDescription) || other.altDescription == altDescription)&&(identical(other.urls, urls) || other.urls == urls)&&(identical(other.user, user) || other.user == user)&&(identical(other.links, links) || other.links == links)&&(identical(other.downloads, downloads) || other.downloads == downloads)&&const DeepCollectionEquality().equals(other.tags, tags)&&(identical(other.exif, exif) || other.exif == exif)&&(identical(other.location, location) || other.location == location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,width,height,color,blurHash,description,altDescription,urls,user,links,downloads,const DeepCollectionEquality().hash(tags),exif,location);

@override
String toString() {
  return 'PhotoDetailModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, width: $width, height: $height, color: $color, blurHash: $blurHash, description: $description, altDescription: $altDescription, urls: $urls, user: $user, links: $links, downloads: $downloads, tags: $tags, exif: $exif, location: $location)';
}


}

/// @nodoc
abstract mixin class $PhotoDetailModelCopyWith<$Res>  {
  factory $PhotoDetailModelCopyWith(PhotoDetailModel value, $Res Function(PhotoDetailModel) _then) = _$PhotoDetailModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'updated_at') String? updatedAt, int width, int height, String? color,@JsonKey(name: 'blur_hash') String? blurHash, String? description,@JsonKey(name: 'alt_description') String? altDescription, PhotoUrls urls, PhotoDetailUser user, PhotoLinks links, int? downloads, List<PhotoTag> tags, PhotoExif? exif, PhotoDetailLocation? location
});


$PhotoUrlsCopyWith<$Res> get urls;$PhotoDetailUserCopyWith<$Res> get user;$PhotoLinksCopyWith<$Res> get links;$PhotoExifCopyWith<$Res>? get exif;$PhotoDetailLocationCopyWith<$Res>? get location;

}
/// @nodoc
class _$PhotoDetailModelCopyWithImpl<$Res>
    implements $PhotoDetailModelCopyWith<$Res> {
  _$PhotoDetailModelCopyWithImpl(this._self, this._then);

  final PhotoDetailModel _self;
  final $Res Function(PhotoDetailModel) _then;

/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = freezed,Object? width = null,Object? height = null,Object? color = freezed,Object? blurHash = freezed,Object? description = freezed,Object? altDescription = freezed,Object? urls = null,Object? user = null,Object? links = null,Object? downloads = freezed,Object? tags = null,Object? exif = freezed,Object? location = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,altDescription: freezed == altDescription ? _self.altDescription : altDescription // ignore: cast_nullable_to_non_nullable
as String?,urls: null == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as PhotoUrls,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as PhotoDetailUser,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as PhotoLinks,downloads: freezed == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<PhotoTag>,exif: freezed == exif ? _self.exif : exif // ignore: cast_nullable_to_non_nullable
as PhotoExif?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as PhotoDetailLocation?,
  ));
}
/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoUrlsCopyWith<$Res> get urls {
  
  return $PhotoUrlsCopyWith<$Res>(_self.urls, (value) {
    return _then(_self.copyWith(urls: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoDetailUserCopyWith<$Res> get user {
  
  return $PhotoDetailUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoLinksCopyWith<$Res> get links {
  
  return $PhotoLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoExifCopyWith<$Res>? get exif {
    if (_self.exif == null) {
    return null;
  }

  return $PhotoExifCopyWith<$Res>(_self.exif!, (value) {
    return _then(_self.copyWith(exif: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoDetailLocationCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $PhotoDetailLocationCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// Adds pattern-matching-related methods to [PhotoDetailModel].
extension PhotoDetailModelPatterns on PhotoDetailModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoDetailModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoDetailModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoDetailModel value)  $default,){
final _that = this;
switch (_that) {
case _PhotoDetailModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoDetailModel value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoDetailModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String? updatedAt,  int width,  int height,  String? color, @JsonKey(name: 'blur_hash')  String? blurHash,  String? description, @JsonKey(name: 'alt_description')  String? altDescription,  PhotoUrls urls,  PhotoDetailUser user,  PhotoLinks links,  int? downloads,  List<PhotoTag> tags,  PhotoExif? exif,  PhotoDetailLocation? location)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoDetailModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.width,_that.height,_that.color,_that.blurHash,_that.description,_that.altDescription,_that.urls,_that.user,_that.links,_that.downloads,_that.tags,_that.exif,_that.location);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String? updatedAt,  int width,  int height,  String? color, @JsonKey(name: 'blur_hash')  String? blurHash,  String? description, @JsonKey(name: 'alt_description')  String? altDescription,  PhotoUrls urls,  PhotoDetailUser user,  PhotoLinks links,  int? downloads,  List<PhotoTag> tags,  PhotoExif? exif,  PhotoDetailLocation? location)  $default,) {final _that = this;
switch (_that) {
case _PhotoDetailModel():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.width,_that.height,_that.color,_that.blurHash,_that.description,_that.altDescription,_that.urls,_that.user,_that.links,_that.downloads,_that.tags,_that.exif,_that.location);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String? updatedAt,  int width,  int height,  String? color, @JsonKey(name: 'blur_hash')  String? blurHash,  String? description, @JsonKey(name: 'alt_description')  String? altDescription,  PhotoUrls urls,  PhotoDetailUser user,  PhotoLinks links,  int? downloads,  List<PhotoTag> tags,  PhotoExif? exif,  PhotoDetailLocation? location)?  $default,) {final _that = this;
switch (_that) {
case _PhotoDetailModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.width,_that.height,_that.color,_that.blurHash,_that.description,_that.altDescription,_that.urls,_that.user,_that.links,_that.downloads,_that.tags,_that.exif,_that.location);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoDetailModel implements PhotoDetailModel {
  const _PhotoDetailModel({required this.id, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, required this.width, required this.height, this.color, @JsonKey(name: 'blur_hash') this.blurHash, this.description, @JsonKey(name: 'alt_description') this.altDescription, required this.urls, required this.user, required this.links, this.downloads, final  List<PhotoTag> tags = const [], this.exif, this.location}): _tags = tags;
  factory _PhotoDetailModel.fromJson(Map<String, dynamic> json) => _$PhotoDetailModelFromJson(json);

@override final  String id;
@override@JsonKey(name: 'created_at') final  String createdAt;
@override@JsonKey(name: 'updated_at') final  String? updatedAt;
@override final  int width;
@override final  int height;
@override final  String? color;
@override@JsonKey(name: 'blur_hash') final  String? blurHash;
@override final  String? description;
@override@JsonKey(name: 'alt_description') final  String? altDescription;
@override final  PhotoUrls urls;
@override final  PhotoDetailUser user;
@override final  PhotoLinks links;
@override final  int? downloads;
 final  List<PhotoTag> _tags;
@override@JsonKey() List<PhotoTag> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override final  PhotoExif? exif;
@override final  PhotoDetailLocation? location;

/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoDetailModelCopyWith<_PhotoDetailModel> get copyWith => __$PhotoDetailModelCopyWithImpl<_PhotoDetailModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoDetailModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoDetailModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.color, color) || other.color == color)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash)&&(identical(other.description, description) || other.description == description)&&(identical(other.altDescription, altDescription) || other.altDescription == altDescription)&&(identical(other.urls, urls) || other.urls == urls)&&(identical(other.user, user) || other.user == user)&&(identical(other.links, links) || other.links == links)&&(identical(other.downloads, downloads) || other.downloads == downloads)&&const DeepCollectionEquality().equals(other._tags, _tags)&&(identical(other.exif, exif) || other.exif == exif)&&(identical(other.location, location) || other.location == location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,width,height,color,blurHash,description,altDescription,urls,user,links,downloads,const DeepCollectionEquality().hash(_tags),exif,location);

@override
String toString() {
  return 'PhotoDetailModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, width: $width, height: $height, color: $color, blurHash: $blurHash, description: $description, altDescription: $altDescription, urls: $urls, user: $user, links: $links, downloads: $downloads, tags: $tags, exif: $exif, location: $location)';
}


}

/// @nodoc
abstract mixin class _$PhotoDetailModelCopyWith<$Res> implements $PhotoDetailModelCopyWith<$Res> {
  factory _$PhotoDetailModelCopyWith(_PhotoDetailModel value, $Res Function(_PhotoDetailModel) _then) = __$PhotoDetailModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'updated_at') String? updatedAt, int width, int height, String? color,@JsonKey(name: 'blur_hash') String? blurHash, String? description,@JsonKey(name: 'alt_description') String? altDescription, PhotoUrls urls, PhotoDetailUser user, PhotoLinks links, int? downloads, List<PhotoTag> tags, PhotoExif? exif, PhotoDetailLocation? location
});


@override $PhotoUrlsCopyWith<$Res> get urls;@override $PhotoDetailUserCopyWith<$Res> get user;@override $PhotoLinksCopyWith<$Res> get links;@override $PhotoExifCopyWith<$Res>? get exif;@override $PhotoDetailLocationCopyWith<$Res>? get location;

}
/// @nodoc
class __$PhotoDetailModelCopyWithImpl<$Res>
    implements _$PhotoDetailModelCopyWith<$Res> {
  __$PhotoDetailModelCopyWithImpl(this._self, this._then);

  final _PhotoDetailModel _self;
  final $Res Function(_PhotoDetailModel) _then;

/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = freezed,Object? width = null,Object? height = null,Object? color = freezed,Object? blurHash = freezed,Object? description = freezed,Object? altDescription = freezed,Object? urls = null,Object? user = null,Object? links = null,Object? downloads = freezed,Object? tags = null,Object? exif = freezed,Object? location = freezed,}) {
  return _then(_PhotoDetailModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as String,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as String?,width: null == width ? _self.width : width // ignore: cast_nullable_to_non_nullable
as int,height: null == height ? _self.height : height // ignore: cast_nullable_to_non_nullable
as int,color: freezed == color ? _self.color : color // ignore: cast_nullable_to_non_nullable
as String?,blurHash: freezed == blurHash ? _self.blurHash : blurHash // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,altDescription: freezed == altDescription ? _self.altDescription : altDescription // ignore: cast_nullable_to_non_nullable
as String?,urls: null == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as PhotoUrls,user: null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as PhotoDetailUser,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as PhotoLinks,downloads: freezed == downloads ? _self.downloads : downloads // ignore: cast_nullable_to_non_nullable
as int?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<PhotoTag>,exif: freezed == exif ? _self.exif : exif // ignore: cast_nullable_to_non_nullable
as PhotoExif?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as PhotoDetailLocation?,
  ));
}

/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoUrlsCopyWith<$Res> get urls {
  
  return $PhotoUrlsCopyWith<$Res>(_self.urls, (value) {
    return _then(_self.copyWith(urls: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoDetailUserCopyWith<$Res> get user {
  
  return $PhotoDetailUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoLinksCopyWith<$Res> get links {
  
  return $PhotoLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoExifCopyWith<$Res>? get exif {
    if (_self.exif == null) {
    return null;
  }

  return $PhotoExifCopyWith<$Res>(_self.exif!, (value) {
    return _then(_self.copyWith(exif: value));
  });
}/// Create a copy of PhotoDetailModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoDetailLocationCopyWith<$Res>? get location {
    if (_self.location == null) {
    return null;
  }

  return $PhotoDetailLocationCopyWith<$Res>(_self.location!, (value) {
    return _then(_self.copyWith(location: value));
  });
}
}


/// @nodoc
mixin _$PhotoDetailUser {

 String get id; String get username; String get name;@JsonKey(name: 'profile_image') ProfileImage get profileImage; String? get bio; String? get location;
/// Create a copy of PhotoDetailUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoDetailUserCopyWith<PhotoDetailUser> get copyWith => _$PhotoDetailUserCopyWithImpl<PhotoDetailUser>(this as PhotoDetailUser, _$identity);

  /// Serializes this PhotoDetailUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.location, location) || other.location == location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,name,profileImage,bio,location);

@override
String toString() {
  return 'PhotoDetailUser(id: $id, username: $username, name: $name, profileImage: $profileImage, bio: $bio, location: $location)';
}


}

/// @nodoc
abstract mixin class $PhotoDetailUserCopyWith<$Res>  {
  factory $PhotoDetailUserCopyWith(PhotoDetailUser value, $Res Function(PhotoDetailUser) _then) = _$PhotoDetailUserCopyWithImpl;
@useResult
$Res call({
 String id, String username, String name,@JsonKey(name: 'profile_image') ProfileImage profileImage, String? bio, String? location
});


$ProfileImageCopyWith<$Res> get profileImage;

}
/// @nodoc
class _$PhotoDetailUserCopyWithImpl<$Res>
    implements $PhotoDetailUserCopyWith<$Res> {
  _$PhotoDetailUserCopyWithImpl(this._self, this._then);

  final PhotoDetailUser _self;
  final $Res Function(PhotoDetailUser) _then;

/// Create a copy of PhotoDetailUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? name = null,Object? profileImage = null,Object? bio = freezed,Object? location = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profileImage: null == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as ProfileImage,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of PhotoDetailUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileImageCopyWith<$Res> get profileImage {
  
  return $ProfileImageCopyWith<$Res>(_self.profileImage, (value) {
    return _then(_self.copyWith(profileImage: value));
  });
}
}


/// Adds pattern-matching-related methods to [PhotoDetailUser].
extension PhotoDetailUserPatterns on PhotoDetailUser {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoDetailUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoDetailUser() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoDetailUser value)  $default,){
final _that = this;
switch (_that) {
case _PhotoDetailUser():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoDetailUser value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoDetailUser() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String name, @JsonKey(name: 'profile_image')  ProfileImage profileImage,  String? bio,  String? location)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoDetailUser() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.profileImage,_that.bio,_that.location);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String name, @JsonKey(name: 'profile_image')  ProfileImage profileImage,  String? bio,  String? location)  $default,) {final _that = this;
switch (_that) {
case _PhotoDetailUser():
return $default(_that.id,_that.username,_that.name,_that.profileImage,_that.bio,_that.location);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String name, @JsonKey(name: 'profile_image')  ProfileImage profileImage,  String? bio,  String? location)?  $default,) {final _that = this;
switch (_that) {
case _PhotoDetailUser() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.profileImage,_that.bio,_that.location);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoDetailUser implements PhotoDetailUser {
  const _PhotoDetailUser({required this.id, required this.username, required this.name, @JsonKey(name: 'profile_image') required this.profileImage, this.bio, this.location});
  factory _PhotoDetailUser.fromJson(Map<String, dynamic> json) => _$PhotoDetailUserFromJson(json);

@override final  String id;
@override final  String username;
@override final  String name;
@override@JsonKey(name: 'profile_image') final  ProfileImage profileImage;
@override final  String? bio;
@override final  String? location;

/// Create a copy of PhotoDetailUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoDetailUserCopyWith<_PhotoDetailUser> get copyWith => __$PhotoDetailUserCopyWithImpl<_PhotoDetailUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoDetailUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoDetailUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.location, location) || other.location == location));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,name,profileImage,bio,location);

@override
String toString() {
  return 'PhotoDetailUser(id: $id, username: $username, name: $name, profileImage: $profileImage, bio: $bio, location: $location)';
}


}

/// @nodoc
abstract mixin class _$PhotoDetailUserCopyWith<$Res> implements $PhotoDetailUserCopyWith<$Res> {
  factory _$PhotoDetailUserCopyWith(_PhotoDetailUser value, $Res Function(_PhotoDetailUser) _then) = __$PhotoDetailUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String name,@JsonKey(name: 'profile_image') ProfileImage profileImage, String? bio, String? location
});


@override $ProfileImageCopyWith<$Res> get profileImage;

}
/// @nodoc
class __$PhotoDetailUserCopyWithImpl<$Res>
    implements _$PhotoDetailUserCopyWith<$Res> {
  __$PhotoDetailUserCopyWithImpl(this._self, this._then);

  final _PhotoDetailUser _self;
  final $Res Function(_PhotoDetailUser) _then;

/// Create a copy of PhotoDetailUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? name = null,Object? profileImage = null,Object? bio = freezed,Object? location = freezed,}) {
  return _then(_PhotoDetailUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profileImage: null == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as ProfileImage,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of PhotoDetailUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileImageCopyWith<$Res> get profileImage {
  
  return $ProfileImageCopyWith<$Res>(_self.profileImage, (value) {
    return _then(_self.copyWith(profileImage: value));
  });
}
}


/// @nodoc
mixin _$PhotoExif {

 String? get make; String? get model; String? get name;@JsonKey(name: 'exposure_time') String? get exposureTime; String? get aperture;@JsonKey(name: 'focal_length') String? get focalLength; int? get iso;
/// Create a copy of PhotoExif
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoExifCopyWith<PhotoExif> get copyWith => _$PhotoExifCopyWithImpl<PhotoExif>(this as PhotoExif, _$identity);

  /// Serializes this PhotoExif to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoExif&&(identical(other.make, make) || other.make == make)&&(identical(other.model, model) || other.model == model)&&(identical(other.name, name) || other.name == name)&&(identical(other.exposureTime, exposureTime) || other.exposureTime == exposureTime)&&(identical(other.aperture, aperture) || other.aperture == aperture)&&(identical(other.focalLength, focalLength) || other.focalLength == focalLength)&&(identical(other.iso, iso) || other.iso == iso));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,make,model,name,exposureTime,aperture,focalLength,iso);

@override
String toString() {
  return 'PhotoExif(make: $make, model: $model, name: $name, exposureTime: $exposureTime, aperture: $aperture, focalLength: $focalLength, iso: $iso)';
}


}

/// @nodoc
abstract mixin class $PhotoExifCopyWith<$Res>  {
  factory $PhotoExifCopyWith(PhotoExif value, $Res Function(PhotoExif) _then) = _$PhotoExifCopyWithImpl;
@useResult
$Res call({
 String? make, String? model, String? name,@JsonKey(name: 'exposure_time') String? exposureTime, String? aperture,@JsonKey(name: 'focal_length') String? focalLength, int? iso
});




}
/// @nodoc
class _$PhotoExifCopyWithImpl<$Res>
    implements $PhotoExifCopyWith<$Res> {
  _$PhotoExifCopyWithImpl(this._self, this._then);

  final PhotoExif _self;
  final $Res Function(PhotoExif) _then;

/// Create a copy of PhotoExif
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? make = freezed,Object? model = freezed,Object? name = freezed,Object? exposureTime = freezed,Object? aperture = freezed,Object? focalLength = freezed,Object? iso = freezed,}) {
  return _then(_self.copyWith(
make: freezed == make ? _self.make : make // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as String?,aperture: freezed == aperture ? _self.aperture : aperture // ignore: cast_nullable_to_non_nullable
as String?,focalLength: freezed == focalLength ? _self.focalLength : focalLength // ignore: cast_nullable_to_non_nullable
as String?,iso: freezed == iso ? _self.iso : iso // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoExif].
extension PhotoExifPatterns on PhotoExif {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoExif value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoExif() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoExif value)  $default,){
final _that = this;
switch (_that) {
case _PhotoExif():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoExif value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoExif() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? make,  String? model,  String? name, @JsonKey(name: 'exposure_time')  String? exposureTime,  String? aperture, @JsonKey(name: 'focal_length')  String? focalLength,  int? iso)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoExif() when $default != null:
return $default(_that.make,_that.model,_that.name,_that.exposureTime,_that.aperture,_that.focalLength,_that.iso);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? make,  String? model,  String? name, @JsonKey(name: 'exposure_time')  String? exposureTime,  String? aperture, @JsonKey(name: 'focal_length')  String? focalLength,  int? iso)  $default,) {final _that = this;
switch (_that) {
case _PhotoExif():
return $default(_that.make,_that.model,_that.name,_that.exposureTime,_that.aperture,_that.focalLength,_that.iso);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? make,  String? model,  String? name, @JsonKey(name: 'exposure_time')  String? exposureTime,  String? aperture, @JsonKey(name: 'focal_length')  String? focalLength,  int? iso)?  $default,) {final _that = this;
switch (_that) {
case _PhotoExif() when $default != null:
return $default(_that.make,_that.model,_that.name,_that.exposureTime,_that.aperture,_that.focalLength,_that.iso);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoExif implements PhotoExif {
  const _PhotoExif({this.make, this.model, this.name, @JsonKey(name: 'exposure_time') this.exposureTime, this.aperture, @JsonKey(name: 'focal_length') this.focalLength, this.iso});
  factory _PhotoExif.fromJson(Map<String, dynamic> json) => _$PhotoExifFromJson(json);

@override final  String? make;
@override final  String? model;
@override final  String? name;
@override@JsonKey(name: 'exposure_time') final  String? exposureTime;
@override final  String? aperture;
@override@JsonKey(name: 'focal_length') final  String? focalLength;
@override final  int? iso;

/// Create a copy of PhotoExif
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoExifCopyWith<_PhotoExif> get copyWith => __$PhotoExifCopyWithImpl<_PhotoExif>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoExifToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoExif&&(identical(other.make, make) || other.make == make)&&(identical(other.model, model) || other.model == model)&&(identical(other.name, name) || other.name == name)&&(identical(other.exposureTime, exposureTime) || other.exposureTime == exposureTime)&&(identical(other.aperture, aperture) || other.aperture == aperture)&&(identical(other.focalLength, focalLength) || other.focalLength == focalLength)&&(identical(other.iso, iso) || other.iso == iso));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,make,model,name,exposureTime,aperture,focalLength,iso);

@override
String toString() {
  return 'PhotoExif(make: $make, model: $model, name: $name, exposureTime: $exposureTime, aperture: $aperture, focalLength: $focalLength, iso: $iso)';
}


}

/// @nodoc
abstract mixin class _$PhotoExifCopyWith<$Res> implements $PhotoExifCopyWith<$Res> {
  factory _$PhotoExifCopyWith(_PhotoExif value, $Res Function(_PhotoExif) _then) = __$PhotoExifCopyWithImpl;
@override @useResult
$Res call({
 String? make, String? model, String? name,@JsonKey(name: 'exposure_time') String? exposureTime, String? aperture,@JsonKey(name: 'focal_length') String? focalLength, int? iso
});




}
/// @nodoc
class __$PhotoExifCopyWithImpl<$Res>
    implements _$PhotoExifCopyWith<$Res> {
  __$PhotoExifCopyWithImpl(this._self, this._then);

  final _PhotoExif _self;
  final $Res Function(_PhotoExif) _then;

/// Create a copy of PhotoExif
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? make = freezed,Object? model = freezed,Object? name = freezed,Object? exposureTime = freezed,Object? aperture = freezed,Object? focalLength = freezed,Object? iso = freezed,}) {
  return _then(_PhotoExif(
make: freezed == make ? _self.make : make // ignore: cast_nullable_to_non_nullable
as String?,model: freezed == model ? _self.model : model // ignore: cast_nullable_to_non_nullable
as String?,name: freezed == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String?,exposureTime: freezed == exposureTime ? _self.exposureTime : exposureTime // ignore: cast_nullable_to_non_nullable
as String?,aperture: freezed == aperture ? _self.aperture : aperture // ignore: cast_nullable_to_non_nullable
as String?,focalLength: freezed == focalLength ? _self.focalLength : focalLength // ignore: cast_nullable_to_non_nullable
as String?,iso: freezed == iso ? _self.iso : iso // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}


/// @nodoc
mixin _$PhotoDetailLocation {

 String? get city; String? get country;
/// Create a copy of PhotoDetailLocation
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoDetailLocationCopyWith<PhotoDetailLocation> get copyWith => _$PhotoDetailLocationCopyWithImpl<PhotoDetailLocation>(this as PhotoDetailLocation, _$identity);

  /// Serializes this PhotoDetailLocation to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoDetailLocation&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,country);

@override
String toString() {
  return 'PhotoDetailLocation(city: $city, country: $country)';
}


}

/// @nodoc
abstract mixin class $PhotoDetailLocationCopyWith<$Res>  {
  factory $PhotoDetailLocationCopyWith(PhotoDetailLocation value, $Res Function(PhotoDetailLocation) _then) = _$PhotoDetailLocationCopyWithImpl;
@useResult
$Res call({
 String? city, String? country
});




}
/// @nodoc
class _$PhotoDetailLocationCopyWithImpl<$Res>
    implements $PhotoDetailLocationCopyWith<$Res> {
  _$PhotoDetailLocationCopyWithImpl(this._self, this._then);

  final PhotoDetailLocation _self;
  final $Res Function(PhotoDetailLocation) _then;

/// Create a copy of PhotoDetailLocation
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? city = freezed,Object? country = freezed,}) {
  return _then(_self.copyWith(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoDetailLocation].
extension PhotoDetailLocationPatterns on PhotoDetailLocation {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoDetailLocation value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoDetailLocation() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoDetailLocation value)  $default,){
final _that = this;
switch (_that) {
case _PhotoDetailLocation():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoDetailLocation value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoDetailLocation() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String? city,  String? country)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoDetailLocation() when $default != null:
return $default(_that.city,_that.country);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String? city,  String? country)  $default,) {final _that = this;
switch (_that) {
case _PhotoDetailLocation():
return $default(_that.city,_that.country);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String? city,  String? country)?  $default,) {final _that = this;
switch (_that) {
case _PhotoDetailLocation() when $default != null:
return $default(_that.city,_that.country);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoDetailLocation implements PhotoDetailLocation {
  const _PhotoDetailLocation({this.city, this.country});
  factory _PhotoDetailLocation.fromJson(Map<String, dynamic> json) => _$PhotoDetailLocationFromJson(json);

@override final  String? city;
@override final  String? country;

/// Create a copy of PhotoDetailLocation
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoDetailLocationCopyWith<_PhotoDetailLocation> get copyWith => __$PhotoDetailLocationCopyWithImpl<_PhotoDetailLocation>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoDetailLocationToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoDetailLocation&&(identical(other.city, city) || other.city == city)&&(identical(other.country, country) || other.country == country));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,city,country);

@override
String toString() {
  return 'PhotoDetailLocation(city: $city, country: $country)';
}


}

/// @nodoc
abstract mixin class _$PhotoDetailLocationCopyWith<$Res> implements $PhotoDetailLocationCopyWith<$Res> {
  factory _$PhotoDetailLocationCopyWith(_PhotoDetailLocation value, $Res Function(_PhotoDetailLocation) _then) = __$PhotoDetailLocationCopyWithImpl;
@override @useResult
$Res call({
 String? city, String? country
});




}
/// @nodoc
class __$PhotoDetailLocationCopyWithImpl<$Res>
    implements _$PhotoDetailLocationCopyWith<$Res> {
  __$PhotoDetailLocationCopyWithImpl(this._self, this._then);

  final _PhotoDetailLocation _self;
  final $Res Function(_PhotoDetailLocation) _then;

/// Create a copy of PhotoDetailLocation
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? city = freezed,Object? country = freezed,}) {
  return _then(_PhotoDetailLocation(
city: freezed == city ? _self.city : city // ignore: cast_nullable_to_non_nullable
as String?,country: freezed == country ? _self.country : country // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}


/// @nodoc
mixin _$PhotoTag {

 String get title;
/// Create a copy of PhotoTag
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoTagCopyWith<PhotoTag> get copyWith => _$PhotoTagCopyWithImpl<PhotoTag>(this as PhotoTag, _$identity);

  /// Serializes this PhotoTag to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoTag&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title);

@override
String toString() {
  return 'PhotoTag(title: $title)';
}


}

/// @nodoc
abstract mixin class $PhotoTagCopyWith<$Res>  {
  factory $PhotoTagCopyWith(PhotoTag value, $Res Function(PhotoTag) _then) = _$PhotoTagCopyWithImpl;
@useResult
$Res call({
 String title
});




}
/// @nodoc
class _$PhotoTagCopyWithImpl<$Res>
    implements $PhotoTagCopyWith<$Res> {
  _$PhotoTagCopyWithImpl(this._self, this._then);

  final PhotoTag _self;
  final $Res Function(PhotoTag) _then;

/// Create a copy of PhotoTag
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? title = null,}) {
  return _then(_self.copyWith(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoTag].
extension PhotoTagPatterns on PhotoTag {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoTag value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoTag() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoTag value)  $default,){
final _that = this;
switch (_that) {
case _PhotoTag():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoTag value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoTag() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoTag() when $default != null:
return $default(_that.title);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String title)  $default,) {final _that = this;
switch (_that) {
case _PhotoTag():
return $default(_that.title);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String title)?  $default,) {final _that = this;
switch (_that) {
case _PhotoTag() when $default != null:
return $default(_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoTag implements PhotoTag {
  const _PhotoTag({required this.title});
  factory _PhotoTag.fromJson(Map<String, dynamic> json) => _$PhotoTagFromJson(json);

@override final  String title;

/// Create a copy of PhotoTag
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoTagCopyWith<_PhotoTag> get copyWith => __$PhotoTagCopyWithImpl<_PhotoTag>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoTagToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoTag&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,title);

@override
String toString() {
  return 'PhotoTag(title: $title)';
}


}

/// @nodoc
abstract mixin class _$PhotoTagCopyWith<$Res> implements $PhotoTagCopyWith<$Res> {
  factory _$PhotoTagCopyWith(_PhotoTag value, $Res Function(_PhotoTag) _then) = __$PhotoTagCopyWithImpl;
@override @useResult
$Res call({
 String title
});




}
/// @nodoc
class __$PhotoTagCopyWithImpl<$Res>
    implements _$PhotoTagCopyWith<$Res> {
  __$PhotoTagCopyWithImpl(this._self, this._then);

  final _PhotoTag _self;
  final $Res Function(_PhotoTag) _then;

/// Create a copy of PhotoTag
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? title = null,}) {
  return _then(_PhotoTag(
title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
