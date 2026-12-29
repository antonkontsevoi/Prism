// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'photo_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PhotoModel {

 String get id;@JsonKey(name: 'created_at') String get createdAt;@JsonKey(name: 'updated_at') String? get updatedAt; int get width; int get height; String? get color;@JsonKey(name: 'blur_hash') String? get blurHash; String? get description;@JsonKey(name: 'alt_description') String? get altDescription; PhotoUrls get urls; PhotoUser get user; PhotoLinks get links;
/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoModelCopyWith<PhotoModel> get copyWith => _$PhotoModelCopyWithImpl<PhotoModel>(this as PhotoModel, _$identity);

  /// Serializes this PhotoModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.color, color) || other.color == color)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash)&&(identical(other.description, description) || other.description == description)&&(identical(other.altDescription, altDescription) || other.altDescription == altDescription)&&(identical(other.urls, urls) || other.urls == urls)&&(identical(other.user, user) || other.user == user)&&(identical(other.links, links) || other.links == links));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,width,height,color,blurHash,description,altDescription,urls,user,links);

@override
String toString() {
  return 'PhotoModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, width: $width, height: $height, color: $color, blurHash: $blurHash, description: $description, altDescription: $altDescription, urls: $urls, user: $user, links: $links)';
}


}

/// @nodoc
abstract mixin class $PhotoModelCopyWith<$Res>  {
  factory $PhotoModelCopyWith(PhotoModel value, $Res Function(PhotoModel) _then) = _$PhotoModelCopyWithImpl;
@useResult
$Res call({
 String id,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'updated_at') String? updatedAt, int width, int height, String? color,@JsonKey(name: 'blur_hash') String? blurHash, String? description,@JsonKey(name: 'alt_description') String? altDescription, PhotoUrls urls, PhotoUser user, PhotoLinks links
});


$PhotoUrlsCopyWith<$Res> get urls;$PhotoUserCopyWith<$Res> get user;$PhotoLinksCopyWith<$Res> get links;

}
/// @nodoc
class _$PhotoModelCopyWithImpl<$Res>
    implements $PhotoModelCopyWith<$Res> {
  _$PhotoModelCopyWithImpl(this._self, this._then);

  final PhotoModel _self;
  final $Res Function(PhotoModel) _then;

/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = freezed,Object? width = null,Object? height = null,Object? color = freezed,Object? blurHash = freezed,Object? description = freezed,Object? altDescription = freezed,Object? urls = null,Object? user = null,Object? links = null,}) {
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
as PhotoUser,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as PhotoLinks,
  ));
}
/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoUrlsCopyWith<$Res> get urls {
  
  return $PhotoUrlsCopyWith<$Res>(_self.urls, (value) {
    return _then(_self.copyWith(urls: value));
  });
}/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoUserCopyWith<$Res> get user {
  
  return $PhotoUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoLinksCopyWith<$Res> get links {
  
  return $PhotoLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// Adds pattern-matching-related methods to [PhotoModel].
extension PhotoModelPatterns on PhotoModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoModel value)  $default,){
final _that = this;
switch (_that) {
case _PhotoModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoModel value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String? updatedAt,  int width,  int height,  String? color, @JsonKey(name: 'blur_hash')  String? blurHash,  String? description, @JsonKey(name: 'alt_description')  String? altDescription,  PhotoUrls urls,  PhotoUser user,  PhotoLinks links)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.width,_that.height,_that.color,_that.blurHash,_that.description,_that.altDescription,_that.urls,_that.user,_that.links);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String? updatedAt,  int width,  int height,  String? color, @JsonKey(name: 'blur_hash')  String? blurHash,  String? description, @JsonKey(name: 'alt_description')  String? altDescription,  PhotoUrls urls,  PhotoUser user,  PhotoLinks links)  $default,) {final _that = this;
switch (_that) {
case _PhotoModel():
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.width,_that.height,_that.color,_that.blurHash,_that.description,_that.altDescription,_that.urls,_that.user,_that.links);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id, @JsonKey(name: 'created_at')  String createdAt, @JsonKey(name: 'updated_at')  String? updatedAt,  int width,  int height,  String? color, @JsonKey(name: 'blur_hash')  String? blurHash,  String? description, @JsonKey(name: 'alt_description')  String? altDescription,  PhotoUrls urls,  PhotoUser user,  PhotoLinks links)?  $default,) {final _that = this;
switch (_that) {
case _PhotoModel() when $default != null:
return $default(_that.id,_that.createdAt,_that.updatedAt,_that.width,_that.height,_that.color,_that.blurHash,_that.description,_that.altDescription,_that.urls,_that.user,_that.links);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoModel implements PhotoModel {
  const _PhotoModel({required this.id, @JsonKey(name: 'created_at') required this.createdAt, @JsonKey(name: 'updated_at') this.updatedAt, required this.width, required this.height, this.color, @JsonKey(name: 'blur_hash') this.blurHash, this.description, @JsonKey(name: 'alt_description') this.altDescription, required this.urls, required this.user, required this.links});
  factory _PhotoModel.fromJson(Map<String, dynamic> json) => _$PhotoModelFromJson(json);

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
@override final  PhotoUser user;
@override final  PhotoLinks links;

/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoModelCopyWith<_PhotoModel> get copyWith => __$PhotoModelCopyWithImpl<_PhotoModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoModel&&(identical(other.id, id) || other.id == id)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.width, width) || other.width == width)&&(identical(other.height, height) || other.height == height)&&(identical(other.color, color) || other.color == color)&&(identical(other.blurHash, blurHash) || other.blurHash == blurHash)&&(identical(other.description, description) || other.description == description)&&(identical(other.altDescription, altDescription) || other.altDescription == altDescription)&&(identical(other.urls, urls) || other.urls == urls)&&(identical(other.user, user) || other.user == user)&&(identical(other.links, links) || other.links == links));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,createdAt,updatedAt,width,height,color,blurHash,description,altDescription,urls,user,links);

@override
String toString() {
  return 'PhotoModel(id: $id, createdAt: $createdAt, updatedAt: $updatedAt, width: $width, height: $height, color: $color, blurHash: $blurHash, description: $description, altDescription: $altDescription, urls: $urls, user: $user, links: $links)';
}


}

/// @nodoc
abstract mixin class _$PhotoModelCopyWith<$Res> implements $PhotoModelCopyWith<$Res> {
  factory _$PhotoModelCopyWith(_PhotoModel value, $Res Function(_PhotoModel) _then) = __$PhotoModelCopyWithImpl;
@override @useResult
$Res call({
 String id,@JsonKey(name: 'created_at') String createdAt,@JsonKey(name: 'updated_at') String? updatedAt, int width, int height, String? color,@JsonKey(name: 'blur_hash') String? blurHash, String? description,@JsonKey(name: 'alt_description') String? altDescription, PhotoUrls urls, PhotoUser user, PhotoLinks links
});


@override $PhotoUrlsCopyWith<$Res> get urls;@override $PhotoUserCopyWith<$Res> get user;@override $PhotoLinksCopyWith<$Res> get links;

}
/// @nodoc
class __$PhotoModelCopyWithImpl<$Res>
    implements _$PhotoModelCopyWith<$Res> {
  __$PhotoModelCopyWithImpl(this._self, this._then);

  final _PhotoModel _self;
  final $Res Function(_PhotoModel) _then;

/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? createdAt = null,Object? updatedAt = freezed,Object? width = null,Object? height = null,Object? color = freezed,Object? blurHash = freezed,Object? description = freezed,Object? altDescription = freezed,Object? urls = null,Object? user = null,Object? links = null,}) {
  return _then(_PhotoModel(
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
as PhotoUser,links: null == links ? _self.links : links // ignore: cast_nullable_to_non_nullable
as PhotoLinks,
  ));
}

/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoUrlsCopyWith<$Res> get urls {
  
  return $PhotoUrlsCopyWith<$Res>(_self.urls, (value) {
    return _then(_self.copyWith(urls: value));
  });
}/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoUserCopyWith<$Res> get user {
  
  return $PhotoUserCopyWith<$Res>(_self.user, (value) {
    return _then(_self.copyWith(user: value));
  });
}/// Create a copy of PhotoModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$PhotoLinksCopyWith<$Res> get links {
  
  return $PhotoLinksCopyWith<$Res>(_self.links, (value) {
    return _then(_self.copyWith(links: value));
  });
}
}


/// @nodoc
mixin _$PhotoUrls {

 String get raw; String get full; String get regular; String get small; String get thumb;
/// Create a copy of PhotoUrls
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoUrlsCopyWith<PhotoUrls> get copyWith => _$PhotoUrlsCopyWithImpl<PhotoUrls>(this as PhotoUrls, _$identity);

  /// Serializes this PhotoUrls to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoUrls&&(identical(other.raw, raw) || other.raw == raw)&&(identical(other.full, full) || other.full == full)&&(identical(other.regular, regular) || other.regular == regular)&&(identical(other.small, small) || other.small == small)&&(identical(other.thumb, thumb) || other.thumb == thumb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,raw,full,regular,small,thumb);

@override
String toString() {
  return 'PhotoUrls(raw: $raw, full: $full, regular: $regular, small: $small, thumb: $thumb)';
}


}

/// @nodoc
abstract mixin class $PhotoUrlsCopyWith<$Res>  {
  factory $PhotoUrlsCopyWith(PhotoUrls value, $Res Function(PhotoUrls) _then) = _$PhotoUrlsCopyWithImpl;
@useResult
$Res call({
 String raw, String full, String regular, String small, String thumb
});




}
/// @nodoc
class _$PhotoUrlsCopyWithImpl<$Res>
    implements $PhotoUrlsCopyWith<$Res> {
  _$PhotoUrlsCopyWithImpl(this._self, this._then);

  final PhotoUrls _self;
  final $Res Function(PhotoUrls) _then;

/// Create a copy of PhotoUrls
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? raw = null,Object? full = null,Object? regular = null,Object? small = null,Object? thumb = null,}) {
  return _then(_self.copyWith(
raw: null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as String,full: null == full ? _self.full : full // ignore: cast_nullable_to_non_nullable
as String,regular: null == regular ? _self.regular : regular // ignore: cast_nullable_to_non_nullable
as String,small: null == small ? _self.small : small // ignore: cast_nullable_to_non_nullable
as String,thumb: null == thumb ? _self.thumb : thumb // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoUrls].
extension PhotoUrlsPatterns on PhotoUrls {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoUrls value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoUrls() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoUrls value)  $default,){
final _that = this;
switch (_that) {
case _PhotoUrls():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoUrls value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoUrls() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String raw,  String full,  String regular,  String small,  String thumb)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoUrls() when $default != null:
return $default(_that.raw,_that.full,_that.regular,_that.small,_that.thumb);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String raw,  String full,  String regular,  String small,  String thumb)  $default,) {final _that = this;
switch (_that) {
case _PhotoUrls():
return $default(_that.raw,_that.full,_that.regular,_that.small,_that.thumb);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String raw,  String full,  String regular,  String small,  String thumb)?  $default,) {final _that = this;
switch (_that) {
case _PhotoUrls() when $default != null:
return $default(_that.raw,_that.full,_that.regular,_that.small,_that.thumb);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoUrls implements PhotoUrls {
  const _PhotoUrls({required this.raw, required this.full, required this.regular, required this.small, required this.thumb});
  factory _PhotoUrls.fromJson(Map<String, dynamic> json) => _$PhotoUrlsFromJson(json);

@override final  String raw;
@override final  String full;
@override final  String regular;
@override final  String small;
@override final  String thumb;

/// Create a copy of PhotoUrls
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoUrlsCopyWith<_PhotoUrls> get copyWith => __$PhotoUrlsCopyWithImpl<_PhotoUrls>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoUrlsToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoUrls&&(identical(other.raw, raw) || other.raw == raw)&&(identical(other.full, full) || other.full == full)&&(identical(other.regular, regular) || other.regular == regular)&&(identical(other.small, small) || other.small == small)&&(identical(other.thumb, thumb) || other.thumb == thumb));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,raw,full,regular,small,thumb);

@override
String toString() {
  return 'PhotoUrls(raw: $raw, full: $full, regular: $regular, small: $small, thumb: $thumb)';
}


}

/// @nodoc
abstract mixin class _$PhotoUrlsCopyWith<$Res> implements $PhotoUrlsCopyWith<$Res> {
  factory _$PhotoUrlsCopyWith(_PhotoUrls value, $Res Function(_PhotoUrls) _then) = __$PhotoUrlsCopyWithImpl;
@override @useResult
$Res call({
 String raw, String full, String regular, String small, String thumb
});




}
/// @nodoc
class __$PhotoUrlsCopyWithImpl<$Res>
    implements _$PhotoUrlsCopyWith<$Res> {
  __$PhotoUrlsCopyWithImpl(this._self, this._then);

  final _PhotoUrls _self;
  final $Res Function(_PhotoUrls) _then;

/// Create a copy of PhotoUrls
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? raw = null,Object? full = null,Object? regular = null,Object? small = null,Object? thumb = null,}) {
  return _then(_PhotoUrls(
raw: null == raw ? _self.raw : raw // ignore: cast_nullable_to_non_nullable
as String,full: null == full ? _self.full : full // ignore: cast_nullable_to_non_nullable
as String,regular: null == regular ? _self.regular : regular // ignore: cast_nullable_to_non_nullable
as String,small: null == small ? _self.small : small // ignore: cast_nullable_to_non_nullable
as String,thumb: null == thumb ? _self.thumb : thumb // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PhotoUser {

 String get id; String get username; String get name;@JsonKey(name: 'profile_image') ProfileImage get profileImage;
/// Create a copy of PhotoUser
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoUserCopyWith<PhotoUser> get copyWith => _$PhotoUserCopyWithImpl<PhotoUser>(this as PhotoUser, _$identity);

  /// Serializes this PhotoUser to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,name,profileImage);

@override
String toString() {
  return 'PhotoUser(id: $id, username: $username, name: $name, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class $PhotoUserCopyWith<$Res>  {
  factory $PhotoUserCopyWith(PhotoUser value, $Res Function(PhotoUser) _then) = _$PhotoUserCopyWithImpl;
@useResult
$Res call({
 String id, String username, String name,@JsonKey(name: 'profile_image') ProfileImage profileImage
});


$ProfileImageCopyWith<$Res> get profileImage;

}
/// @nodoc
class _$PhotoUserCopyWithImpl<$Res>
    implements $PhotoUserCopyWith<$Res> {
  _$PhotoUserCopyWithImpl(this._self, this._then);

  final PhotoUser _self;
  final $Res Function(PhotoUser) _then;

/// Create a copy of PhotoUser
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? name = null,Object? profileImage = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profileImage: null == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as ProfileImage,
  ));
}
/// Create a copy of PhotoUser
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ProfileImageCopyWith<$Res> get profileImage {
  
  return $ProfileImageCopyWith<$Res>(_self.profileImage, (value) {
    return _then(_self.copyWith(profileImage: value));
  });
}
}


/// Adds pattern-matching-related methods to [PhotoUser].
extension PhotoUserPatterns on PhotoUser {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoUser value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoUser() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoUser value)  $default,){
final _that = this;
switch (_that) {
case _PhotoUser():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoUser value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoUser() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String name, @JsonKey(name: 'profile_image')  ProfileImage profileImage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoUser() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.profileImage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String name, @JsonKey(name: 'profile_image')  ProfileImage profileImage)  $default,) {final _that = this;
switch (_that) {
case _PhotoUser():
return $default(_that.id,_that.username,_that.name,_that.profileImage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String name, @JsonKey(name: 'profile_image')  ProfileImage profileImage)?  $default,) {final _that = this;
switch (_that) {
case _PhotoUser() when $default != null:
return $default(_that.id,_that.username,_that.name,_that.profileImage);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoUser implements PhotoUser {
  const _PhotoUser({required this.id, required this.username, required this.name, @JsonKey(name: 'profile_image') required this.profileImage});
  factory _PhotoUser.fromJson(Map<String, dynamic> json) => _$PhotoUserFromJson(json);

@override final  String id;
@override final  String username;
@override final  String name;
@override@JsonKey(name: 'profile_image') final  ProfileImage profileImage;

/// Create a copy of PhotoUser
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoUserCopyWith<_PhotoUser> get copyWith => __$PhotoUserCopyWithImpl<_PhotoUser>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoUserToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoUser&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.name, name) || other.name == name)&&(identical(other.profileImage, profileImage) || other.profileImage == profileImage));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,username,name,profileImage);

@override
String toString() {
  return 'PhotoUser(id: $id, username: $username, name: $name, profileImage: $profileImage)';
}


}

/// @nodoc
abstract mixin class _$PhotoUserCopyWith<$Res> implements $PhotoUserCopyWith<$Res> {
  factory _$PhotoUserCopyWith(_PhotoUser value, $Res Function(_PhotoUser) _then) = __$PhotoUserCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String name,@JsonKey(name: 'profile_image') ProfileImage profileImage
});


@override $ProfileImageCopyWith<$Res> get profileImage;

}
/// @nodoc
class __$PhotoUserCopyWithImpl<$Res>
    implements _$PhotoUserCopyWith<$Res> {
  __$PhotoUserCopyWithImpl(this._self, this._then);

  final _PhotoUser _self;
  final $Res Function(_PhotoUser) _then;

/// Create a copy of PhotoUser
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? name = null,Object? profileImage = null,}) {
  return _then(_PhotoUser(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,profileImage: null == profileImage ? _self.profileImage : profileImage // ignore: cast_nullable_to_non_nullable
as ProfileImage,
  ));
}

/// Create a copy of PhotoUser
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
mixin _$ProfileImage {

 String get small; String get medium; String get large;
/// Create a copy of ProfileImage
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileImageCopyWith<ProfileImage> get copyWith => _$ProfileImageCopyWithImpl<ProfileImage>(this as ProfileImage, _$identity);

  /// Serializes this ProfileImage to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileImage&&(identical(other.small, small) || other.small == small)&&(identical(other.medium, medium) || other.medium == medium)&&(identical(other.large, large) || other.large == large));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,small,medium,large);

@override
String toString() {
  return 'ProfileImage(small: $small, medium: $medium, large: $large)';
}


}

/// @nodoc
abstract mixin class $ProfileImageCopyWith<$Res>  {
  factory $ProfileImageCopyWith(ProfileImage value, $Res Function(ProfileImage) _then) = _$ProfileImageCopyWithImpl;
@useResult
$Res call({
 String small, String medium, String large
});




}
/// @nodoc
class _$ProfileImageCopyWithImpl<$Res>
    implements $ProfileImageCopyWith<$Res> {
  _$ProfileImageCopyWithImpl(this._self, this._then);

  final ProfileImage _self;
  final $Res Function(ProfileImage) _then;

/// Create a copy of ProfileImage
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? small = null,Object? medium = null,Object? large = null,}) {
  return _then(_self.copyWith(
small: null == small ? _self.small : small // ignore: cast_nullable_to_non_nullable
as String,medium: null == medium ? _self.medium : medium // ignore: cast_nullable_to_non_nullable
as String,large: null == large ? _self.large : large // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [ProfileImage].
extension ProfileImagePatterns on ProfileImage {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileImage value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileImage() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileImage value)  $default,){
final _that = this;
switch (_that) {
case _ProfileImage():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileImage value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileImage() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String small,  String medium,  String large)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileImage() when $default != null:
return $default(_that.small,_that.medium,_that.large);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String small,  String medium,  String large)  $default,) {final _that = this;
switch (_that) {
case _ProfileImage():
return $default(_that.small,_that.medium,_that.large);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String small,  String medium,  String large)?  $default,) {final _that = this;
switch (_that) {
case _ProfileImage() when $default != null:
return $default(_that.small,_that.medium,_that.large);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ProfileImage implements ProfileImage {
  const _ProfileImage({required this.small, required this.medium, required this.large});
  factory _ProfileImage.fromJson(Map<String, dynamic> json) => _$ProfileImageFromJson(json);

@override final  String small;
@override final  String medium;
@override final  String large;

/// Create a copy of ProfileImage
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileImageCopyWith<_ProfileImage> get copyWith => __$ProfileImageCopyWithImpl<_ProfileImage>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ProfileImageToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileImage&&(identical(other.small, small) || other.small == small)&&(identical(other.medium, medium) || other.medium == medium)&&(identical(other.large, large) || other.large == large));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,small,medium,large);

@override
String toString() {
  return 'ProfileImage(small: $small, medium: $medium, large: $large)';
}


}

/// @nodoc
abstract mixin class _$ProfileImageCopyWith<$Res> implements $ProfileImageCopyWith<$Res> {
  factory _$ProfileImageCopyWith(_ProfileImage value, $Res Function(_ProfileImage) _then) = __$ProfileImageCopyWithImpl;
@override @useResult
$Res call({
 String small, String medium, String large
});




}
/// @nodoc
class __$ProfileImageCopyWithImpl<$Res>
    implements _$ProfileImageCopyWith<$Res> {
  __$ProfileImageCopyWithImpl(this._self, this._then);

  final _ProfileImage _self;
  final $Res Function(_ProfileImage) _then;

/// Create a copy of ProfileImage
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? small = null,Object? medium = null,Object? large = null,}) {
  return _then(_ProfileImage(
small: null == small ? _self.small : small // ignore: cast_nullable_to_non_nullable
as String,medium: null == medium ? _self.medium : medium // ignore: cast_nullable_to_non_nullable
as String,large: null == large ? _self.large : large // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}


/// @nodoc
mixin _$PhotoLinks {

 String get self; String get html; String get download;@JsonKey(name: 'download_location') String get downloadLocation;
/// Create a copy of PhotoLinks
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhotoLinksCopyWith<PhotoLinks> get copyWith => _$PhotoLinksCopyWithImpl<PhotoLinks>(this as PhotoLinks, _$identity);

  /// Serializes this PhotoLinks to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhotoLinks&&(identical(other.self, self) || other.self == self)&&(identical(other.html, html) || other.html == html)&&(identical(other.download, download) || other.download == download)&&(identical(other.downloadLocation, downloadLocation) || other.downloadLocation == downloadLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,self,html,download,downloadLocation);

@override
String toString() {
  return 'PhotoLinks(self: $self, html: $html, download: $download, downloadLocation: $downloadLocation)';
}


}

/// @nodoc
abstract mixin class $PhotoLinksCopyWith<$Res>  {
  factory $PhotoLinksCopyWith(PhotoLinks value, $Res Function(PhotoLinks) _then) = _$PhotoLinksCopyWithImpl;
@useResult
$Res call({
 String self, String html, String download,@JsonKey(name: 'download_location') String downloadLocation
});




}
/// @nodoc
class _$PhotoLinksCopyWithImpl<$Res>
    implements $PhotoLinksCopyWith<$Res> {
  _$PhotoLinksCopyWithImpl(this._self, this._then);

  final PhotoLinks _self;
  final $Res Function(PhotoLinks) _then;

/// Create a copy of PhotoLinks
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? self = null,Object? html = null,Object? download = null,Object? downloadLocation = null,}) {
  return _then(_self.copyWith(
self: null == self ? _self.self : self // ignore: cast_nullable_to_non_nullable
as String,html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as String,downloadLocation: null == downloadLocation ? _self.downloadLocation : downloadLocation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [PhotoLinks].
extension PhotoLinksPatterns on PhotoLinks {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhotoLinks value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhotoLinks() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhotoLinks value)  $default,){
final _that = this;
switch (_that) {
case _PhotoLinks():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhotoLinks value)?  $default,){
final _that = this;
switch (_that) {
case _PhotoLinks() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String self,  String html,  String download, @JsonKey(name: 'download_location')  String downloadLocation)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhotoLinks() when $default != null:
return $default(_that.self,_that.html,_that.download,_that.downloadLocation);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String self,  String html,  String download, @JsonKey(name: 'download_location')  String downloadLocation)  $default,) {final _that = this;
switch (_that) {
case _PhotoLinks():
return $default(_that.self,_that.html,_that.download,_that.downloadLocation);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String self,  String html,  String download, @JsonKey(name: 'download_location')  String downloadLocation)?  $default,) {final _that = this;
switch (_that) {
case _PhotoLinks() when $default != null:
return $default(_that.self,_that.html,_that.download,_that.downloadLocation);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PhotoLinks implements PhotoLinks {
  const _PhotoLinks({required this.self, required this.html, required this.download, @JsonKey(name: 'download_location') required this.downloadLocation});
  factory _PhotoLinks.fromJson(Map<String, dynamic> json) => _$PhotoLinksFromJson(json);

@override final  String self;
@override final  String html;
@override final  String download;
@override@JsonKey(name: 'download_location') final  String downloadLocation;

/// Create a copy of PhotoLinks
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhotoLinksCopyWith<_PhotoLinks> get copyWith => __$PhotoLinksCopyWithImpl<_PhotoLinks>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PhotoLinksToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhotoLinks&&(identical(other.self, self) || other.self == self)&&(identical(other.html, html) || other.html == html)&&(identical(other.download, download) || other.download == download)&&(identical(other.downloadLocation, downloadLocation) || other.downloadLocation == downloadLocation));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,self,html,download,downloadLocation);

@override
String toString() {
  return 'PhotoLinks(self: $self, html: $html, download: $download, downloadLocation: $downloadLocation)';
}


}

/// @nodoc
abstract mixin class _$PhotoLinksCopyWith<$Res> implements $PhotoLinksCopyWith<$Res> {
  factory _$PhotoLinksCopyWith(_PhotoLinks value, $Res Function(_PhotoLinks) _then) = __$PhotoLinksCopyWithImpl;
@override @useResult
$Res call({
 String self, String html, String download,@JsonKey(name: 'download_location') String downloadLocation
});




}
/// @nodoc
class __$PhotoLinksCopyWithImpl<$Res>
    implements _$PhotoLinksCopyWith<$Res> {
  __$PhotoLinksCopyWithImpl(this._self, this._then);

  final _PhotoLinks _self;
  final $Res Function(_PhotoLinks) _then;

/// Create a copy of PhotoLinks
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? self = null,Object? html = null,Object? download = null,Object? downloadLocation = null,}) {
  return _then(_PhotoLinks(
self: null == self ? _self.self : self // ignore: cast_nullable_to_non_nullable
as String,html: null == html ? _self.html : html // ignore: cast_nullable_to_non_nullable
as String,download: null == download ? _self.download : download // ignore: cast_nullable_to_non_nullable
as String,downloadLocation: null == downloadLocation ? _self.downloadLocation : downloadLocation // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
